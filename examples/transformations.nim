# MIT License
#
# Copyright (c) 2022 Can Joshua Lehmann
#
# Permission is hereby granted, free of charge, to any person obtaining a copy
# of this software and associated documentation files (the "Software"), to deal
# in the Software without restriction, including without limitation the rights
# to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
# copies of the Software, and to permit persons to whom the Software is
# furnished to do so, subject to the following conditions:
#
# The above copyright notice and this permission notice shall be included in all
# copies or substantial portions of the Software.
#
# THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
# IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
# FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
# AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
# LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
# OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
# SOFTWARE.

import geometrymath
import std/math

# This example demonstrates how to perform 2D transformations on a Vec2 point.
# To do this, we use a Mat3 transformation matrix and represent the 2D point
# as a Vec3 with z=1 (homogeneous coordinates).

# 1. Define a 2D point
let point = Vec2(x: 10, y: 0)

# 2. Create a rotation matrix to rotate by 90 degrees
let rotation = Mat3.rotateZ(Deg(90))

# 3. Create a translation matrix to move the point by (5, 5)
# We need to create a Mat3 that represents a 2D translation.
var translation = Mat3.identity()
translation[0, 2] = 5
translation[1, 2] = 5

# 4. Combine the matrices. Note that the order matters.
# First, we rotate the point, then we translate it.
let transformation = translation * rotation

# 5. Apply the transformation to the point.
# We convert the Vec2 to a Vec3 (with z=1) to apply the Mat3 transformation.
let point3 = Vec3(x: point.x, y: point.y, z: 1.0)
let transformedPoint3 = transformation * point3
let transformedPoint = Vec2(x: transformedPoint3.x, y: transformedPoint3.y)

echo "Original point: ", point
echo "Transformed point: ", transformedPoint

# The expected result is a point rotated by 90 degrees around the origin to (0, 10)
# and then translated by (5, 5), resulting in (5, 15).
