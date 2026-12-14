#!/usr/bin/env python
from build123d import *
from ocp_viewer import *

KEYSWITCH_LENGTH = 14 * MM
PLATE_THICKNESS = 1.5 * MM
KEYSWITCH_SPACING = 5.05 * MM
KEYSWITCH_DISTANCE = KEYSWITCH_LENGTH + KEYSWITCH_SPACING


def build_plate(rows: int = 3, columns: int = 5) -> BuildSketch:

    def build_socket(row: int, column: int) -> BuildSketch:
        with BuildSketch() as profile:
            Rectangle(KEYSWITCH_DISTANCE, KEYSWITCH_DISTANCE)
            Rectangle(KEYSWITCH_LENGTH, KEYSWITCH_LENGTH, mode=Mode.SUBTRACT)

        return profile

    with BuildPart() as part:
        for row in range(rows):
            build_socket()
        extrude(amount=PLATE_THICKNESS)

    return part


show(build_plate())