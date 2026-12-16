# Sourced by impl_1 after post-route phys_opt_design (see build.tcl).
#
# The router's timing estimate differs from the sign-off analysis on some
# paths (compare the router's "Estimated Timing Summary" with the final
# timing in the run log), so it leaves setup and hold violations, often as
# detours on short nets. Rerouting the nets of the failing endpoints
# separately in timing-driven mode (-auto_delay) removes most of them.

proc post_route_failing_nets {kind} {
  set nets {}
  foreach path [get_timing_paths -$kind -max_paths 1000 -nworst 1 -slack_lesser_than 0] {
    lappend nets {*}[get_nets -quiet -of_objects [get_property ENDPOINT_PIN $path]]
  }
  return [lsort -unique $nets]
}

proc post_route_reroute {nets} {
  if {[llength $nets] == 0} return
  set nets [get_nets $nets]
  route_design -unroute -nets $nets
  route_design -nets $nets -auto_delay
  set unrouted {}
  # INTRASITE: the net stays within one site and needs no routing resources.
  foreach net [get_nets -quiet $nets -filter {ROUTE_STATUS != ROUTED && ROUTE_STATUS != INTRASITE}] {
    lappend unrouted "$net ([get_property ROUTE_STATUS $net])"
  }
  if {[llength $unrouted]} {
    error "post_route.tcl: nets not routed after rerouting: [join $unrouted {, }]"
  }
}

proc post_route_summary {step} {
  set setup [lindex [get_timing_paths -setup -max_paths 1] 0]
  set hold [lindex [get_timing_paths -hold -max_paths 1] 0]
  puts "post_route.tcl: after $step: WNS=[get_property SLACK $setup] WHS=[get_property SLACK $hold]"
}

post_route_summary "post-route phys_opt_design"
post_route_reroute [post_route_failing_nets setup]
post_route_reroute [post_route_failing_nets hold]
post_route_summary "rerouting failing nets"
phys_opt_design -directive AggressiveExplore
post_route_reroute [lsort -unique [concat [post_route_failing_nets setup] [post_route_failing_nets hold]]]
post_route_summary "phys_opt_design and second rerouting"
