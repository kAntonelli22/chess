extends Node

# ui signals
signal start
signal quit

# board signals
signal piece_clicked(piece: Piece)
signal piece_hovered(piece: Piece)
signal cell_clicked(cell: Cell)
signal cell_hovered(cell: Cell)
