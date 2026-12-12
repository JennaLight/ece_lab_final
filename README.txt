# Final Lab

## Name
Jenna Light
Adrian Leven

## Summary
In this lab, we leveraged past experience with flip-flops, adders, and multiplexes to create a dual function timer and stop watch. We added selector functionality that allows the user to choose which of these two tools to use, and thus which half of the circuit to enable. A combination of synchronous and asynchronous triggers allowed us to reset the value of the tools and synchronize the clock with a 1Hz clock frequency. Our code was integrated into provided starter code in order to output to a 7 segment display and to properly synchronize the clock. The stopwatch counts upward through 59 seconds and resets to 0, while the timer starts at a given value and counts down to 0 and remains at 0 until reset. The circuit is controlled by a combination of the switches present on the Basys board, as well as BtnC to serve as a reset.
