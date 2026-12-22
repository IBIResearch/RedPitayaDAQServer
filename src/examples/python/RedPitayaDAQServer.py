import socket
import time
import numpy as np
import select

class RedPitaya:
    _host = None
    _port = 5025
    _dataPort = 5026
    _delim = '\n'
    _socket = None
    _dataSocket = None
    
    def __init__(self, host, port = 5025, dataPort = 5026):
        self._host = host
        self._port = port
        self._dataPort = dataPort
        
        self._socket = socket.socket(socket.AF_INET, socket.SOCK_STREAM)
        self._socket.connect((self._host, self._port))
        self._dataSocket = socket.socket(socket.AF_INET, socket.SOCK_STREAM)
        self._dataSocket.connect((self._host, self._dataPort))
    
    def send(self, command):
        # Flush input buffer
        input = [self._socket]
        while True:
            inputready, o, e = select.select(input,[],[], 0.0)
            if len(inputready) == 0:
                break
            for s in inputready:
                s.recv(1)
        
        self._socket.sendall((command + self._delim).encode())
    
    def receive(self):
        fileHandle = self._socket.makefile('r')
        data = fileHandle.readline().strip()
        
        # Strings start and end with '"' to mark them. Remove those.
        if data[0] == '"' and data[-1] == '"':
            data = data[1:-1]

        return data
    
    def query(self, command):
        self.send(command)
        return self.receive()
    
    ## Data acquisition
    
    def _receiveData(self, numBytes):
        data = bytearray()
        while len(data) < numBytes:
            part = self._dataSocket.recv(numBytes - len(data))
            if not part:
                raise ConnectionError("The data connection was closed")
            data += part
        return bytes(data)
    
    def readSamples(self, startSamp, numSamples, chunkSize = 25000):
        # Skip the lead-in and the delays inside the board (FPGA image 12), so that
        # sample 0 belongs to the start of the outputs
        dec = int(self.query("RP:ADC:DECimation?"))
        startSamp += round(float(self.query("RP:DELay?")) / dec)

        reply = self.query("RP:ADC:DATa:PIPElined? %d,%d,%d" % (startSamp, numSamples, chunkSize))
        if reply != "1":
            raise RuntimeError("The server refused the transfer: " + reply)

        data = bytearray()
        receivedSamples = 0
        while receivedSamples < numSamples:
            chunk = min(chunkSize, numSamples - receivedSamples)
            data += self._receiveData(4 * chunk) # two channels, 16 bit
            self._receiveData(21) # status and performance data of the chunk
            receivedSamples += chunk

        # One row per ADC channel
        return np.frombuffer(bytes(data), dtype = "<i2").reshape((2, numSamples), order = "F")
