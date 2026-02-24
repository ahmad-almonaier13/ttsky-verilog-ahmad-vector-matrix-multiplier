# SPDX-FileCopyrightText: © 2024 Tiny Tapeout
# SPDX-License-Identifier: Apache-2.0

import cocotb
from cocotb.clock import Clock
from cocotb.triggers import ClockCycles


def expected_result(v0, v1):
    """
    Compute expected 2x2 matrix multiplication with internal weights:
    m00=3, m01=2
    m10=1, m11=4
    Truncate to 8 bits
    """
    r0 = (v0*3 + v1*2) & 0xFF  # truncate to 8 bits
    r1 = (v0*1 + v1*4) & 0xFF
    return r0, r1


@cocotb.test()
async def test_tt_um_vec_mat_mult(dut):
    dut._log.info("Start cocotb test for tt_um_vec_mat_mult")

    # Create a clock on dut.clk, period 80 us
    clock = Clock(dut.clk, 80, units="us")
    cocotb.start_soon(clock.start())

    # Reset sequence
    dut._log.info("Applying reset")
    dut.ena.value = 1
    dut.ui_in.value = 0
    dut.uio_in.value = 0
    dut.rst_n.value = 0
    await ClockCycles(dut.clk, 10)
    dut.rst_n.value = 1
    await ClockCycles(dut.clk, 2)  # wait 2 cycles for outputs to settle

    dut._log.info("Reset complete, starting tests")

    # List of test vectors: (ui_in, uio_in)
    test_vectors = [
         (0, 0),
         (1, 0),
         (3,2)
    ]

    for v0, v1 in test_vectors:
        dut.ui_in.value = v0
        dut.uio_in.value = v1
        await ClockCycles(dut.clk, 10)  # <- wait 10 cycles for sequential outputs

        # Compute expected outputs
        exp_r0, exp_r1 = expected_result(v0, v1)

        # Log inputs and outputs
        dut._log.info(
            f"Inputs: v0={v0}, v1={v1} | Expected: r0={exp_r0}, r1={exp_r1} | "
            f"DUT: r0={int(dut.uo_out.value)}, r1={int(dut.uio_out.value)}"
        )

        # Assertions
        assert int(dut.uo_out.value) == exp_r0, f"r0 mismatch for inputs {v0},{v1}"
        assert int(dut.uio_out.value) == exp_r1, f"r1 mismatch for inputs {v0},{v1}"

    dut._log.info("All tests passed!")