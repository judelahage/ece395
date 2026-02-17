#include <header1.h>
#include <stdio.h>

// GPIO base address and output_val offset
#define GPIO_BASE 0x10012000
#define OUTPUT_VAL_OFFSET 0x0C

int main() {
  int error = 0;
  int ledNum = 0;

  // Variable to hold the output_val register readback
  // Set a breakpoint after the assignment to inspect this in the debugger
  // Memory address: 0x1001200C (GPIO_BASE + 0x0C), 4-byte lookahead
  volatile int output_val = 0;

  // Pointer to the GPIO output_val register at 0x1001200C
  volatile int *output_val_reg =
      (volatile int *)(GPIO_BASE + OUTPUT_VAL_OFFSET);

  // Array containing LED order: Red, Green, Blue
  int colors[NUM_LEDS] = {RED_LED, GREEN_LED, BLUE_LED};

  setupGPIO();

  while (!error) {
    // Turn ON external LED
    setLED(EXT_LED, ON);

    // Turn ON current LED from array
    setLED(colors[ledNum], ON);

    // Read back the output_val register (0x1001200C)
    // Inspect this variable in debugger or watch memory at 0x1001200C
    output_val = *output_val_reg; // BREAKPOINT HERE to read output_val

    delay(DELAY);

    // Turn OFF external LED
    setLED(EXT_LED, OFF);

    // Turn OFF current LED from array
    error = setLED(colors[ledNum], OFF);
    delay(DELAY);

    // Move to next LED
    ledNum++;

    // Loop back to beginning if past last LED
    if (ledNum >= NUM_LEDS)
      ledNum = 0;
  }

  return 0;
}
