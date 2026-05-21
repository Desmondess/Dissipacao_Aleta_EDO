extends Node

#returns an zero square matrix of size dimension in array of arrays format 
func create_square_matrix(dimension:int) -> Array:
	var matrix:Array[Array] = []
	for i in range(dimension):
		matrix.append([])
		for j in range(dimension):
			matrix[i][j].append(0.0)
	return matrix

func resolva(A, b):

	var n = b.size()

	#  eliminacao
	for i in range(n):

		var pivot = A[i][i]

		for j in range(i, n):

			A[i][j] /= pivot

		b[i] /= pivot

		for k in range(i + 1, n):

			var factor = A[k][i]

			for j in range(i, n):

				A[k][j] -= factor * A[i][j]

			b[k] -= factor * b[i]

	#  substuicao
	var x = []

	for i in range(n):
		x.append(0.0)

	for i in range(n - 1, -1, -1):

		x[i] = b[i]

		for j in range(i + 1, n):

			x[i] -= A[i][j] * x[j]

	return x