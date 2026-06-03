import Foundation

// All built-in stages. Sequential IDs control unlock chain.
enum StageLibrary {
    static func all() -> [StageBlueprint] {
        chapter1() + chapter2() + chapter3() + chapter4() + chapter5() + chapter6() + chapter7()
    }

    // MARK: Chapter 1 — Learn to Blink (easy)
    static func chapter1() -> [StageBlueprint] {
        [
            StageBlueprint(
                id: 1, chapter: 1, cols: 7, rows: 11, blinkLimit: 5,
                tiles: [
                    [.wall,.wall,.wall,.wall,.wall,.wall,.wall],
                    [.wall,.player,.empty,.empty,.empty,.empty,.wall],
                    [.wall,.empty,.wall,.wall,.wall,.empty,.wall],
                    [.wall,.empty,.wall,.empty,.wall,.empty,.wall],
                    [.wall,.empty,.phaseWall,.empty,.phaseWall,.empty,.wall],
                    [.wall,.empty,.wall,.collectible,.wall,.empty,.wall],
                    [.wall,.empty,.wall,.wall,.wall,.empty,.wall],
                    [.wall,.empty,.empty,.empty,.empty,.empty,.wall],
                    [.wall,.wall,.empty,.wall,.wall,.wall,.wall],
                    [.wall,.empty,.empty,.exit,.empty,.empty,.wall],
                    [.wall,.wall,.wall,.wall,.wall,.wall,.wall],
                ],
                timeDoorPeriod: 0, teleportPairs: [], laserRows: [],
                collectibles: [TilePos(col: 3, row: 5)],
                title: "First Blink", difficulty: .easy
            ),
            StageBlueprint(
                id: 2, chapter: 1, cols: 7, rows: 11, blinkLimit: 6,
                tiles: [
                    [.wall,.wall,.wall,.wall,.wall,.wall,.wall],
                    [.wall,.player,.empty,.empty,.empty,.empty,.wall],
                    [.wall,.empty,.wall,.wall,.wall,.empty,.wall],
                    [.wall,.empty,.empty,.timeDoor,.empty,.empty,.wall],
                    [.wall,.wall,.wall,.empty,.wall,.wall,.wall],
                    [.wall,.empty,.empty,.empty,.empty,.empty,.wall],
                    [.wall,.empty,.wall,.wall,.wall,.empty,.wall],
                    [.wall,.empty,.collectible,.empty,.empty,.empty,.wall],
                    [.wall,.wall,.empty,.wall,.wall,.wall,.wall],
                    [.wall,.empty,.empty,.exit,.empty,.empty,.wall],
                    [.wall,.wall,.wall,.wall,.wall,.wall,.wall],
                ],
                timeDoorPeriod: 8, teleportPairs: [], laserRows: [],
                collectibles: [TilePos(col: 2, row: 7)],
                title: "Time Gate", difficulty: .easy
            ),
            StageBlueprint(
                id: 3, chapter: 1, cols: 7, rows: 11, blinkLimit: 7,
                tiles: [
                    [.wall,.wall,.wall,.wall,.wall,.wall,.wall],
                    [.wall,.player,.empty,.empty,.empty,.empty,.wall],
                    [.wall,.empty,.wall,.wall,.wall,.empty,.wall],
                    [.wall,.laser,.laser,.laser,.laser,.laser,.wall],
                    [.wall,.empty,.empty,.collectible,.empty,.empty,.wall],
                    [.wall,.empty,.wall,.wall,.wall,.empty,.wall],
                    [.wall,.laser,.laser,.laser,.laser,.laser,.wall],
                    [.wall,.empty,.empty,.empty,.empty,.empty,.wall],
                    [.wall,.wall,.empty,.wall,.wall,.wall,.wall],
                    [.wall,.empty,.empty,.exit,.empty,.empty,.wall],
                    [.wall,.wall,.wall,.wall,.wall,.wall,.wall],
                ],
                timeDoorPeriod: 0, teleportPairs: [], laserRows: [3, 6],
                collectibles: [TilePos(col: 3, row: 4)],
                title: "Laser Field", difficulty: .easy
            ),
            StageBlueprint(
                id: 4, chapter: 1, cols: 7, rows: 11, blinkLimit: 8,
                tiles: [
                    [.wall,.wall,.wall,.wall,.wall,.wall,.wall],
                    [.wall,.player,.empty,.empty,.empty,.empty,.wall],
                    [.wall,.wall,.wall,.ghostBridge,.wall,.wall,.wall],
                    [.wall,.empty,.empty,.empty,.empty,.collectible,.wall],
                    [.wall,.wall,.wall,.ghostBridge,.wall,.wall,.wall],
                    [.wall,.empty,.empty,.empty,.empty,.empty,.wall],
                    [.wall,.wall,.wall,.ghostBridge,.wall,.wall,.wall],
                    [.wall,.empty,.empty,.empty,.empty,.empty,.wall],
                    [.wall,.wall,.empty,.wall,.wall,.wall,.wall],
                    [.wall,.empty,.empty,.exit,.empty,.empty,.wall],
                    [.wall,.wall,.wall,.wall,.wall,.wall,.wall],
                ],
                timeDoorPeriod: 0, teleportPairs: [], laserRows: [],
                collectibles: [TilePos(col: 5, row: 3)],
                title: "Ghost Bridge", difficulty: .easy
            ),
            StageBlueprint(
                id: 5, chapter: 1, cols: 7, rows: 11, blinkLimit: 6,
                tiles: [
                    [.wall,.wall,.wall,.wall,.wall,.wall,.wall],
                    [.wall,.player,.empty,.empty,.empty,.empty,.wall],
                    [.wall,.empty,.wall,.wall,.wall,.empty,.wall],
                    [.wall,.empty,.wall,.teleport,.wall,.empty,.wall],
                    [.wall,.empty,.wall,.wall,.wall,.empty,.wall],
                    [.wall,.wall,.wall,.wall,.wall,.wall,.wall],
                    [.wall,.empty,.wall,.wall,.wall,.empty,.wall],
                    [.wall,.empty,.wall,.teleport,.wall,.collectible,.wall],
                    [.wall,.empty,.wall,.wall,.wall,.empty,.wall],
                    [.wall,.empty,.empty,.exit,.empty,.empty,.wall],
                    [.wall,.wall,.wall,.wall,.wall,.wall,.wall],
                ],
                timeDoorPeriod: 0,
                teleportPairs: [(TilePos(col: 3, row: 3), TilePos(col: 3, row: 7))],
                laserRows: [],
                collectibles: [TilePos(col: 5, row: 7)],
                title: "Spatial Jump", difficulty: .easy
            ),
        ]
    }

    // MARK: Chapter 2 — Time Traps (medium)
    static func chapter2() -> [StageBlueprint] {
        [
            StageBlueprint(
                id: 6, chapter: 2, cols: 9, rows: 13, blinkLimit: 8,
                tiles: [
                    [.wall,.wall,.wall,.wall,.wall,.wall,.wall,.wall,.wall],
                    [.wall,.player,.empty,.empty,.empty,.empty,.empty,.empty,.wall],
                    [.wall,.empty,.wall,.wall,.phaseWall,.wall,.wall,.empty,.wall],
                    [.wall,.empty,.wall,.empty,.collectible,.empty,.wall,.empty,.wall],
                    [.wall,.empty,.phaseWall,.empty,.wall,.empty,.phaseWall,.empty,.wall],
                    [.wall,.empty,.wall,.empty,.empty,.empty,.wall,.empty,.wall],
                    [.wall,.empty,.wall,.wall,.timeDoor,.wall,.wall,.empty,.wall],
                    [.wall,.empty,.empty,.empty,.empty,.empty,.empty,.empty,.wall],
                    [.wall,.wall,.wall,.laser,.laser,.laser,.wall,.wall,.wall],
                    [.wall,.empty,.empty,.empty,.empty,.empty,.collectible,.empty,.wall],
                    [.wall,.empty,.wall,.wall,.wall,.wall,.wall,.empty,.wall],
                    [.wall,.empty,.empty,.empty,.exit,.empty,.empty,.empty,.wall],
                    [.wall,.wall,.wall,.wall,.wall,.wall,.wall,.wall,.wall],
                ],
                timeDoorPeriod: 10, teleportPairs: [], laserRows: [8],
                collectibles: [TilePos(col: 4, row: 3), TilePos(col: 6, row: 9)],
                title: "Phase & Time", difficulty: .medium
            ),
            StageBlueprint(
                id: 7, chapter: 2, cols: 9, rows: 13, blinkLimit: 9,
                tiles: [
                    [.wall,.wall,.wall,.wall,.wall,.wall,.wall,.wall,.wall],
                    [.wall,.player,.empty,.empty,.empty,.empty,.empty,.empty,.wall],
                    [.wall,.laser,.laser,.laser,.laser,.laser,.laser,.laser,.wall],
                    [.wall,.empty,.empty,.empty,.empty,.empty,.empty,.empty,.wall],
                    [.wall,.empty,.wall,.wall,.wall,.wall,.wall,.empty,.wall],
                    [.wall,.empty,.wall,.empty,.collectible,.empty,.wall,.empty,.wall],
                    [.wall,.empty,.wall,.empty,.timeDoor,.empty,.wall,.empty,.wall],
                    [.wall,.empty,.wall,.empty,.empty,.empty,.wall,.empty,.wall],
                    [.wall,.empty,.wall,.wall,.wall,.wall,.wall,.empty,.wall],
                    [.wall,.empty,.empty,.empty,.collectible,.empty,.empty,.empty,.wall],
                    [.wall,.laser,.laser,.laser,.laser,.laser,.laser,.laser,.wall],
                    [.wall,.empty,.empty,.empty,.exit,.empty,.empty,.empty,.wall],
                    [.wall,.wall,.wall,.wall,.wall,.wall,.wall,.wall,.wall],
                ],
                timeDoorPeriod: 12, teleportPairs: [], laserRows: [2, 10],
                collectibles: [TilePos(col: 4, row: 5), TilePos(col: 4, row: 9)],
                title: "Double Laser", difficulty: .medium
            ),
            StageBlueprint(
                id: 8, chapter: 2, cols: 9, rows: 13, blinkLimit: 10,
                tiles: [
                    [.wall,.wall,.wall,.wall,.wall,.wall,.wall,.wall,.wall],
                    [.wall,.player,.empty,.empty,.empty,.empty,.empty,.empty,.wall],
                    [.wall,.empty,.wall,.wall,.wall,.wall,.wall,.empty,.wall],
                    [.wall,.empty,.wall,.teleport,.empty,.teleport,.wall,.empty,.wall],
                    [.wall,.empty,.wall,.wall,.wall,.wall,.wall,.empty,.wall],
                    [.wall,.laser,.laser,.laser,.laser,.laser,.laser,.laser,.wall],
                    [.wall,.empty,.wall,.wall,.wall,.wall,.wall,.empty,.wall],
                    [.wall,.empty,.wall,.teleport,.collectible,.teleport,.wall,.empty,.wall],
                    [.wall,.empty,.wall,.wall,.wall,.wall,.wall,.empty,.wall],
                    [.wall,.empty,.empty,.empty,.empty,.empty,.empty,.empty,.wall],
                    [.wall,.wall,.empty,.wall,.wall,.wall,.empty,.wall,.wall],
                    [.wall,.empty,.empty,.empty,.exit,.empty,.empty,.empty,.wall],
                    [.wall,.wall,.wall,.wall,.wall,.wall,.wall,.wall,.wall],
                ],
                timeDoorPeriod: 0,
                teleportPairs: [
                    (TilePos(col: 3, row: 3), TilePos(col: 5, row: 7)),
                    (TilePos(col: 5, row: 3), TilePos(col: 3, row: 7)),
                ],
                laserRows: [5],
                collectibles: [TilePos(col: 4, row: 7)],
                title: "Mirror Jump", difficulty: .medium
            ),
            // Stage 9 — new
            StageBlueprint(
                id: 9, chapter: 2, cols: 9, rows: 13, blinkLimit: 9,
                tiles: [
                    [.wall,.wall,.wall,.wall,.wall,.wall,.wall,.wall,.wall],
                    [.wall,.player,.empty,.empty,.empty,.empty,.empty,.empty,.wall],
                    [.wall,.laser,.laser,.laser,.laser,.laser,.laser,.laser,.wall],
                    [.wall,.empty,.empty,.phaseWall,.empty,.phaseWall,.empty,.empty,.wall],
                    [.wall,.empty,.empty,.empty,.collectible,.empty,.empty,.empty,.wall],
                    [.wall,.empty,.empty,.phaseWall,.empty,.phaseWall,.empty,.empty,.wall],
                    [.wall,.wall,.wall,.empty,.wall,.empty,.wall,.wall,.wall],
                    [.wall,.empty,.empty,.empty,.timeDoor,.empty,.empty,.empty,.wall],
                    [.wall,.empty,.wall,.wall,.empty,.wall,.wall,.empty,.wall],
                    [.wall,.empty,.empty,.empty,.empty,.empty,.empty,.empty,.wall],
                    [.wall,.laser,.laser,.laser,.laser,.laser,.laser,.laser,.wall],
                    [.wall,.empty,.empty,.empty,.exit,.empty,.empty,.empty,.wall],
                    [.wall,.wall,.wall,.wall,.wall,.wall,.wall,.wall,.wall],
                ],
                timeDoorPeriod: 8, teleportPairs: [], laserRows: [2, 10],
                collectibles: [TilePos(col: 4, row: 4)],
                title: "Phase Crossing", difficulty: .medium
            ),
            // Stage 10 — new
            StageBlueprint(
                id: 10, chapter: 2, cols: 9, rows: 13, blinkLimit: 10,
                tiles: [
                    [.wall,.wall,.wall,.wall,.wall,.wall,.wall,.wall,.wall],
                    [.wall,.player,.empty,.empty,.empty,.empty,.empty,.empty,.wall],
                    [.wall,.empty,.wall,.wall,.wall,.wall,.wall,.empty,.wall],
                    [.wall,.empty,.wall,.teleport,.empty,.empty,.wall,.empty,.wall],
                    [.wall,.empty,.phaseWall,.empty,.collectible,.empty,.phaseWall,.empty,.wall],
                    [.wall,.empty,.wall,.empty,.empty,.teleport,.wall,.empty,.wall],
                    [.wall,.empty,.wall,.wall,.wall,.wall,.wall,.empty,.wall],
                    [.wall,.laser,.laser,.laser,.laser,.laser,.laser,.laser,.wall],
                    [.wall,.empty,.empty,.empty,.empty,.empty,.empty,.empty,.wall],
                    [.wall,.empty,.wall,.wall,.timeDoor,.wall,.wall,.empty,.wall],
                    [.wall,.empty,.empty,.empty,.empty,.empty,.empty,.empty,.wall],
                    [.wall,.empty,.empty,.empty,.exit,.empty,.empty,.empty,.wall],
                    [.wall,.wall,.wall,.wall,.wall,.wall,.wall,.wall,.wall],
                ],
                timeDoorPeriod: 9,
                teleportPairs: [(TilePos(col: 3, row: 3), TilePos(col: 5, row: 5))],
                laserRows: [7],
                collectibles: [TilePos(col: 4, row: 4)],
                title: "Blink & Warp", difficulty: .medium
            ),
        ]
    }

    // MARK: Chapter 3 — Space Traps (hard)
    static func chapter3() -> [StageBlueprint] {
        [
            StageBlueprint(
                id: 11, chapter: 3, cols: 9, rows: 13, blinkLimit: 10,
                tiles: [
                    [.wall,.wall,.wall,.wall,.wall,.wall,.wall,.wall,.wall],
                    [.wall,.player,.empty,.empty,.empty,.empty,.empty,.empty,.wall],
                    [.wall,.empty,.phaseWall,.phaseWall,.collectible,.phaseWall,.phaseWall,.empty,.wall],
                    [.wall,.empty,.empty,.empty,.empty,.empty,.empty,.empty,.wall],
                    [.wall,.wall,.wall,.wall,.ghostBridge,.wall,.wall,.wall,.wall],
                    [.wall,.empty,.empty,.empty,.empty,.empty,.empty,.empty,.wall],
                    [.wall,.empty,.phaseWall,.phaseWall,.collectible,.phaseWall,.phaseWall,.empty,.wall],
                    [.wall,.empty,.empty,.empty,.empty,.empty,.empty,.empty,.wall],
                    [.wall,.wall,.wall,.wall,.ghostBridge,.wall,.wall,.wall,.wall],
                    [.wall,.empty,.empty,.empty,.empty,.empty,.empty,.empty,.wall],
                    [.wall,.wall,.empty,.wall,.wall,.wall,.empty,.wall,.wall],
                    [.wall,.empty,.empty,.empty,.exit,.empty,.empty,.empty,.wall],
                    [.wall,.wall,.wall,.wall,.wall,.wall,.wall,.wall,.wall],
                ],
                timeDoorPeriod: 0, teleportPairs: [], laserRows: [],
                collectibles: [TilePos(col: 4, row: 2), TilePos(col: 4, row: 6)],
                title: "Phase Maze", difficulty: .hard
            ),
            StageBlueprint(
                id: 12, chapter: 3, cols: 9, rows: 13, blinkLimit: 12,
                tiles: [
                    [.wall,.wall,.wall,.wall,.wall,.wall,.wall,.wall,.wall],
                    [.wall,.player,.empty,.empty,.empty,.empty,.empty,.empty,.wall],
                    [.wall,.empty,.wall,.wall,.timeDoor,.wall,.wall,.empty,.wall],
                    [.wall,.empty,.wall,.empty,.collectible,.empty,.wall,.empty,.wall],
                    [.wall,.empty,.phaseWall,.empty,.wall,.empty,.phaseWall,.empty,.wall],
                    [.wall,.laser,.laser,.laser,.empty,.laser,.laser,.laser,.wall],
                    [.wall,.empty,.phaseWall,.empty,.wall,.empty,.phaseWall,.empty,.wall],
                    [.wall,.empty,.wall,.empty,.collectible,.empty,.wall,.empty,.wall],
                    [.wall,.empty,.wall,.wall,.timeDoor,.wall,.wall,.empty,.wall],
                    [.wall,.empty,.empty,.empty,.empty,.empty,.empty,.empty,.wall],
                    [.wall,.wall,.empty,.wall,.wall,.wall,.empty,.wall,.wall],
                    [.wall,.empty,.empty,.empty,.exit,.empty,.empty,.empty,.wall],
                    [.wall,.wall,.wall,.wall,.wall,.wall,.wall,.wall,.wall],
                ],
                timeDoorPeriod: 9, teleportPairs: [], laserRows: [5],
                collectibles: [TilePos(col: 4, row: 3), TilePos(col: 4, row: 7)],
                title: "Convergence", difficulty: .hard
            ),
            // Stage 13 — new
            StageBlueprint(
                id: 13, chapter: 3, cols: 9, rows: 13, blinkLimit: 10,
                tiles: [
                    [.wall,.wall,.wall,.wall,.wall,.wall,.wall,.wall,.wall],
                    [.wall,.player,.empty,.empty,.empty,.empty,.empty,.empty,.wall],
                    [.wall,.laser,.laser,.laser,.laser,.laser,.laser,.laser,.wall],
                    [.wall,.empty,.empty,.phaseWall,.empty,.phaseWall,.empty,.empty,.wall],
                    [.wall,.empty,.empty,.empty,.collectible,.empty,.empty,.empty,.wall],
                    [.wall,.empty,.empty,.phaseWall,.empty,.phaseWall,.empty,.empty,.wall],
                    [.wall,.wall,.wall,.empty,.wall,.empty,.wall,.wall,.wall],
                    [.wall,.empty,.empty,.empty,.empty,.empty,.empty,.empty,.wall],
                    [.wall,.empty,.ghostBridge,.wall,.wall,.wall,.ghostBridge,.empty,.wall],
                    [.wall,.empty,.empty,.empty,.empty,.empty,.empty,.empty,.wall],
                    [.wall,.laser,.laser,.laser,.laser,.laser,.laser,.laser,.wall],
                    [.wall,.empty,.empty,.empty,.exit,.empty,.empty,.empty,.wall],
                    [.wall,.wall,.wall,.wall,.wall,.wall,.wall,.wall,.wall],
                ],
                timeDoorPeriod: 0, teleportPairs: [], laserRows: [2, 10],
                collectibles: [TilePos(col: 4, row: 4)],
                title: "Parallel Lines", difficulty: .hard
            ),
            // Stage 14 — new
            StageBlueprint(
                id: 14, chapter: 3, cols: 9, rows: 13, blinkLimit: 11,
                tiles: [
                    [.wall,.wall,.wall,.wall,.wall,.wall,.wall,.wall,.wall],
                    [.wall,.player,.empty,.empty,.empty,.empty,.empty,.empty,.wall],
                    [.wall,.empty,.wall,.wall,.wall,.wall,.wall,.empty,.wall],
                    [.wall,.empty,.wall,.teleport,.empty,.teleport,.wall,.empty,.wall],
                    [.wall,.empty,.wall,.wall,.wall,.wall,.wall,.empty,.wall],
                    [.wall,.empty,.empty,.empty,.collectible,.empty,.empty,.empty,.wall],
                    [.wall,.laser,.laser,.laser,.laser,.laser,.laser,.laser,.wall],
                    [.wall,.empty,.empty,.empty,.empty,.empty,.empty,.empty,.wall],
                    [.wall,.empty,.wall,.teleport,.wall,.teleport,.wall,.empty,.wall],
                    [.wall,.empty,.wall,.wall,.wall,.wall,.wall,.empty,.wall],
                    [.wall,.empty,.empty,.empty,.empty,.empty,.empty,.empty,.wall],
                    [.wall,.empty,.empty,.empty,.exit,.empty,.empty,.empty,.wall],
                    [.wall,.wall,.wall,.wall,.wall,.wall,.wall,.wall,.wall],
                ],
                timeDoorPeriod: 0,
                teleportPairs: [
                    (TilePos(col: 3, row: 3), TilePos(col: 3, row: 8)),
                    (TilePos(col: 5, row: 3), TilePos(col: 5, row: 8)),
                ],
                laserRows: [6],
                collectibles: [TilePos(col: 4, row: 5)],
                title: "Warp Web", difficulty: .hard
            ),
            // Stage 15 — new
            StageBlueprint(
                id: 15, chapter: 3, cols: 9, rows: 13, blinkLimit: 12,
                tiles: [
                    [.wall,.wall,.wall,.wall,.wall,.wall,.wall,.wall,.wall],
                    [.wall,.player,.empty,.empty,.empty,.empty,.empty,.empty,.wall],
                    [.wall,.empty,.phaseWall,.wall,.wall,.wall,.phaseWall,.empty,.wall],
                    [.wall,.empty,.empty,.empty,.empty,.empty,.empty,.empty,.wall],
                    [.wall,.wall,.wall,.ghostBridge,.wall,.ghostBridge,.wall,.wall,.wall],
                    [.wall,.empty,.empty,.empty,.collectible,.empty,.empty,.empty,.wall],
                    [.wall,.empty,.phaseWall,.wall,.timeDoor,.wall,.phaseWall,.empty,.wall],
                    [.wall,.empty,.empty,.empty,.empty,.empty,.empty,.empty,.wall],
                    [.wall,.wall,.wall,.ghostBridge,.wall,.ghostBridge,.wall,.wall,.wall],
                    [.wall,.empty,.empty,.empty,.collectible,.empty,.empty,.empty,.wall],
                    [.wall,.wall,.empty,.wall,.wall,.wall,.empty,.wall,.wall],
                    [.wall,.empty,.empty,.empty,.exit,.empty,.empty,.empty,.wall],
                    [.wall,.wall,.wall,.wall,.wall,.wall,.wall,.wall,.wall],
                ],
                timeDoorPeriod: 7, teleportPairs: [], laserRows: [],
                collectibles: [TilePos(col: 4, row: 5), TilePos(col: 4, row: 9)],
                title: "Ghost Crossing", difficulty: .hard
            ),
        ]
    }

    // MARK: Chapter 4 — Multi-Reality (hard/extreme)
    static func chapter4() -> [StageBlueprint] {
        [
            StageBlueprint(
                id: 16, chapter: 4, cols: 9, rows: 15, blinkLimit: 12,
                tiles: [
                    [.wall,.wall,.wall,.wall,.wall,.wall,.wall,.wall,.wall],
                    [.wall,.player,.empty,.empty,.empty,.empty,.empty,.empty,.wall],
                    [.wall,.empty,.phaseWall,.wall,.wall,.wall,.phaseWall,.empty,.wall],
                    [.wall,.empty,.empty,.empty,.timeDoor,.empty,.empty,.empty,.wall],
                    [.wall,.wall,.ghostBridge,.wall,.wall,.wall,.ghostBridge,.wall,.wall],
                    [.wall,.empty,.empty,.empty,.collectible,.empty,.empty,.empty,.wall],
                    [.wall,.laser,.laser,.laser,.laser,.laser,.laser,.laser,.wall],
                    [.wall,.empty,.empty,.empty,.empty,.empty,.empty,.empty,.wall],
                    [.wall,.empty,.teleport,.wall,.wall,.wall,.teleport,.empty,.wall],
                    [.wall,.empty,.empty,.empty,.collectible,.empty,.empty,.empty,.wall],
                    [.wall,.wall,.ghostBridge,.wall,.wall,.wall,.ghostBridge,.wall,.wall],
                    [.wall,.empty,.empty,.empty,.empty,.empty,.empty,.empty,.wall],
                    [.wall,.empty,.phaseWall,.wall,.wall,.wall,.phaseWall,.empty,.wall],
                    [.wall,.empty,.empty,.empty,.exit,.empty,.empty,.empty,.wall],
                    [.wall,.wall,.wall,.wall,.wall,.wall,.wall,.wall,.wall],
                ],
                timeDoorPeriod: 11,
                teleportPairs: [(TilePos(col: 2, row: 8), TilePos(col: 6, row: 8))],
                laserRows: [6],
                collectibles: [TilePos(col: 4, row: 5), TilePos(col: 4, row: 9)],
                title: "Reality Shift", difficulty: .hard
            ),
            StageBlueprint(
                id: 17, chapter: 4, cols: 9, rows: 15, blinkLimit: 14,
                tiles: [
                    [.wall,.wall,.wall,.wall,.wall,.wall,.wall,.wall,.wall],
                    [.wall,.player,.empty,.empty,.empty,.empty,.empty,.empty,.wall],
                    [.wall,.laser,.laser,.laser,.laser,.laser,.laser,.laser,.wall],
                    [.wall,.empty,.empty,.empty,.empty,.empty,.empty,.empty,.wall],
                    [.wall,.empty,.phaseWall,.phaseWall,.collectible,.phaseWall,.phaseWall,.empty,.wall],
                    [.wall,.empty,.empty,.empty,.empty,.empty,.empty,.empty,.wall],
                    [.wall,.wall,.wall,.wall,.timeDoor,.wall,.wall,.wall,.wall],
                    [.wall,.empty,.empty,.empty,.empty,.empty,.empty,.empty,.wall],
                    [.wall,.empty,.ghostBridge,.ghostBridge,.collectible,.ghostBridge,.ghostBridge,.empty,.wall],
                    [.wall,.empty,.empty,.empty,.empty,.empty,.empty,.empty,.wall],
                    [.wall,.laser,.laser,.laser,.laser,.laser,.laser,.laser,.wall],
                    [.wall,.empty,.empty,.empty,.empty,.empty,.empty,.empty,.wall],
                    [.wall,.empty,.teleport,.wall,.wall,.wall,.teleport,.empty,.wall],
                    [.wall,.empty,.empty,.empty,.exit,.empty,.empty,.empty,.wall],
                    [.wall,.wall,.wall,.wall,.wall,.wall,.wall,.wall,.wall],
                ],
                timeDoorPeriod: 14,
                teleportPairs: [(TilePos(col: 2, row: 12), TilePos(col: 6, row: 12))],
                laserRows: [2, 10],
                collectibles: [TilePos(col: 4, row: 4), TilePos(col: 4, row: 8)],
                title: "Final Escape", difficulty: .extreme
            ),
            // Stage 18 — new
            StageBlueprint(
                id: 18, chapter: 4, cols: 9, rows: 15, blinkLimit: 12,
                tiles: [
                    [.wall,.wall,.wall,.wall,.wall,.wall,.wall,.wall,.wall],
                    [.wall,.player,.empty,.empty,.empty,.empty,.empty,.empty,.wall],
                    [.wall,.empty,.wall,.wall,.wall,.wall,.wall,.empty,.wall],
                    [.wall,.empty,.phaseWall,.empty,.collectible,.empty,.phaseWall,.empty,.wall],
                    [.wall,.empty,.wall,.wall,.wall,.wall,.wall,.empty,.wall],
                    [.wall,.laser,.laser,.laser,.laser,.laser,.laser,.laser,.wall],
                    [.wall,.empty,.wall,.wall,.wall,.wall,.wall,.empty,.wall],
                    [.wall,.empty,.empty,.empty,.timeDoor,.empty,.empty,.empty,.wall],
                    [.wall,.wall,.ghostBridge,.wall,.wall,.wall,.ghostBridge,.wall,.wall],
                    [.wall,.empty,.empty,.empty,.collectible,.empty,.empty,.empty,.wall],
                    [.wall,.empty,.phaseWall,.wall,.wall,.wall,.phaseWall,.empty,.wall],
                    [.wall,.empty,.empty,.empty,.empty,.empty,.empty,.empty,.wall],
                    [.wall,.laser,.laser,.laser,.laser,.laser,.laser,.laser,.wall],
                    [.wall,.empty,.empty,.empty,.exit,.empty,.empty,.empty,.wall],
                    [.wall,.wall,.wall,.wall,.wall,.wall,.wall,.wall,.wall],
                ],
                timeDoorPeriod: 10, teleportPairs: [], laserRows: [5, 12],
                collectibles: [TilePos(col: 4, row: 3), TilePos(col: 4, row: 9)],
                title: "Crossfire", difficulty: .extreme
            ),
        ]
    }

    // MARK: Chapter 5 — Dark Maze (extreme)
    static func chapter5() -> [StageBlueprint] {
        [
            StageBlueprint(
                id: 19, chapter: 5, cols: 11, rows: 15, blinkLimit: 10,
                tiles: [
                    [.wall,.wall,.wall,.wall,.wall,.wall,.wall,.wall,.wall,.wall,.wall],
                    [.wall,.player,.empty,.empty,.empty,.empty,.empty,.empty,.empty,.empty,.wall],
                    [.wall,.empty,.wall,.wall,.wall,.wall,.wall,.wall,.wall,.empty,.wall],
                    [.wall,.empty,.wall,.phaseWall,.empty,.empty,.phaseWall,.empty,.wall,.empty,.wall],
                    [.wall,.empty,.wall,.empty,.wall,.wall,.empty,.wall,.wall,.empty,.wall],
                    [.wall,.laser,.laser,.laser,.laser,.laser,.laser,.laser,.laser,.laser,.wall],
                    [.wall,.empty,.wall,.empty,.wall,.wall,.empty,.wall,.wall,.empty,.wall],
                    [.wall,.empty,.wall,.empty,.empty,.collectible,.empty,.empty,.wall,.empty,.wall],
                    [.wall,.empty,.wall,.wall,.wall,.wall,.wall,.wall,.wall,.empty,.wall],
                    [.wall,.empty,.empty,.empty,.empty,.empty,.empty,.empty,.empty,.empty,.wall],
                    [.wall,.wall,.wall,.wall,.ghostBridge,.wall,.ghostBridge,.wall,.wall,.wall,.wall],
                    [.wall,.empty,.empty,.empty,.empty,.empty,.empty,.empty,.empty,.empty,.wall],
                    [.wall,.empty,.phaseWall,.wall,.wall,.wall,.wall,.wall,.phaseWall,.empty,.wall],
                    [.wall,.empty,.empty,.empty,.empty,.exit,.empty,.empty,.empty,.empty,.wall],
                    [.wall,.wall,.wall,.wall,.wall,.wall,.wall,.wall,.wall,.wall,.wall],
                ],
                timeDoorPeriod: 0, teleportPairs: [], laserRows: [5],
                collectibles: [TilePos(col: 5, row: 7)],
                title: "The Labyrinth", difficulty: .extreme
            ),
            StageBlueprint(
                id: 20, chapter: 5, cols: 11, rows: 15, blinkLimit: 11,
                tiles: [
                    [.wall,.wall,.wall,.wall,.wall,.wall,.wall,.wall,.wall,.wall,.wall],
                    [.wall,.player,.empty,.empty,.empty,.empty,.empty,.empty,.empty,.empty,.wall],
                    [.wall,.laser,.laser,.laser,.laser,.laser,.laser,.laser,.laser,.laser,.wall],
                    [.wall,.empty,.empty,.phaseWall,.empty,.empty,.empty,.phaseWall,.empty,.empty,.wall],
                    [.wall,.empty,.wall,.empty,.wall,.wall,.wall,.empty,.wall,.empty,.wall],
                    [.wall,.empty,.wall,.empty,.wall,.collectible,.wall,.empty,.wall,.empty,.wall],
                    [.wall,.empty,.wall,.empty,.wall,.wall,.wall,.empty,.wall,.empty,.wall],
                    [.wall,.empty,.empty,.empty,.empty,.timeDoor,.empty,.empty,.empty,.empty,.wall],
                    [.wall,.wall,.wall,.wall,.empty,.wall,.empty,.wall,.wall,.wall,.wall],
                    [.wall,.empty,.empty,.empty,.empty,.empty,.empty,.empty,.empty,.empty,.wall],
                    [.wall,.empty,.phaseWall,.wall,.wall,.wall,.wall,.wall,.phaseWall,.empty,.wall],
                    [.wall,.empty,.empty,.empty,.empty,.empty,.empty,.empty,.empty,.empty,.wall],
                    [.wall,.laser,.laser,.laser,.laser,.laser,.laser,.laser,.laser,.laser,.wall],
                    [.wall,.empty,.empty,.empty,.empty,.exit,.empty,.empty,.empty,.empty,.wall],
                    [.wall,.wall,.wall,.wall,.wall,.wall,.wall,.wall,.wall,.wall,.wall],
                ],
                timeDoorPeriod: 8, teleportPairs: [], laserRows: [2, 12],
                collectibles: [TilePos(col: 5, row: 5)],
                title: "Dark Corridor", difficulty: .extreme
            ),
            StageBlueprint(
                id: 21, chapter: 5, cols: 11, rows: 15, blinkLimit: 12,
                tiles: [
                    [.wall,.wall,.wall,.wall,.wall,.wall,.wall,.wall,.wall,.wall,.wall],
                    [.wall,.player,.empty,.empty,.empty,.empty,.empty,.empty,.empty,.empty,.wall],
                    [.wall,.empty,.wall,.wall,.wall,.wall,.wall,.wall,.wall,.empty,.wall],
                    [.wall,.empty,.wall,.teleport,.empty,.empty,.teleport,.empty,.wall,.empty,.wall],
                    [.wall,.empty,.wall,.wall,.wall,.wall,.wall,.wall,.wall,.empty,.wall],
                    [.wall,.laser,.laser,.laser,.laser,.laser,.laser,.laser,.laser,.laser,.wall],
                    [.wall,.empty,.wall,.wall,.wall,.wall,.wall,.wall,.wall,.empty,.wall],
                    [.wall,.empty,.wall,.empty,.empty,.collectible,.empty,.empty,.wall,.empty,.wall],
                    [.wall,.empty,.phaseWall,.empty,.wall,.wall,.wall,.empty,.phaseWall,.empty,.wall],
                    [.wall,.empty,.wall,.empty,.empty,.empty,.empty,.empty,.wall,.empty,.wall],
                    [.wall,.empty,.wall,.wall,.wall,.phaseWall,.wall,.wall,.wall,.empty,.wall],
                    [.wall,.empty,.empty,.empty,.empty,.empty,.empty,.empty,.empty,.empty,.wall],
                    [.wall,.wall,.wall,.ghostBridge,.wall,.wall,.wall,.ghostBridge,.wall,.wall,.wall],
                    [.wall,.empty,.empty,.empty,.empty,.exit,.empty,.empty,.empty,.empty,.wall],
                    [.wall,.wall,.wall,.wall,.wall,.wall,.wall,.wall,.wall,.wall,.wall],
                ],
                timeDoorPeriod: 0,
                teleportPairs: [(TilePos(col: 3, row: 3), TilePos(col: 6, row: 3))],
                laserRows: [5],
                collectibles: [TilePos(col: 5, row: 7)],
                title: "Void Warp", difficulty: .extreme
            ),
            StageBlueprint(
                id: 22, chapter: 5, cols: 11, rows: 15, blinkLimit: 10,
                tiles: [
                    [.wall,.wall,.wall,.wall,.wall,.wall,.wall,.wall,.wall,.wall,.wall],
                    [.wall,.player,.empty,.empty,.empty,.empty,.empty,.empty,.empty,.empty,.wall],
                    [.wall,.empty,.phaseWall,.wall,.wall,.wall,.wall,.wall,.phaseWall,.empty,.wall],
                    [.wall,.empty,.empty,.empty,.empty,.collectible,.empty,.empty,.empty,.empty,.wall],
                    [.wall,.laser,.laser,.laser,.laser,.laser,.laser,.laser,.laser,.laser,.wall],
                    [.wall,.empty,.empty,.phaseWall,.empty,.empty,.empty,.phaseWall,.empty,.empty,.wall],
                    [.wall,.empty,.wall,.empty,.wall,.wall,.wall,.empty,.wall,.empty,.wall],
                    [.wall,.empty,.wall,.empty,.wall,.timeDoor,.wall,.empty,.wall,.empty,.wall],
                    [.wall,.empty,.wall,.empty,.wall,.wall,.wall,.empty,.wall,.empty,.wall],
                    [.wall,.empty,.empty,.phaseWall,.empty,.empty,.empty,.phaseWall,.empty,.empty,.wall],
                    [.wall,.laser,.laser,.laser,.laser,.laser,.laser,.laser,.laser,.laser,.wall],
                    [.wall,.empty,.empty,.empty,.empty,.collectible,.empty,.empty,.empty,.empty,.wall],
                    [.wall,.empty,.ghostBridge,.wall,.wall,.wall,.wall,.wall,.ghostBridge,.empty,.wall],
                    [.wall,.empty,.empty,.empty,.empty,.exit,.empty,.empty,.empty,.empty,.wall],
                    [.wall,.wall,.wall,.wall,.wall,.wall,.wall,.wall,.wall,.wall,.wall],
                ],
                timeDoorPeriod: 9, teleportPairs: [], laserRows: [4, 10],
                collectibles: [TilePos(col: 5, row: 3), TilePos(col: 5, row: 11)],
                title: "Cascade", difficulty: .extreme
            ),
            StageBlueprint(
                id: 23, chapter: 5, cols: 11, rows: 15, blinkLimit: 12,
                tiles: [
                    [.wall,.wall,.wall,.wall,.wall,.wall,.wall,.wall,.wall,.wall,.wall],
                    [.wall,.player,.empty,.empty,.empty,.empty,.empty,.empty,.empty,.empty,.wall],
                    [.wall,.laser,.laser,.laser,.laser,.laser,.laser,.laser,.laser,.laser,.wall],
                    [.wall,.empty,.phaseWall,.empty,.phaseWall,.empty,.phaseWall,.empty,.phaseWall,.empty,.wall],
                    [.wall,.empty,.empty,.wall,.empty,.wall,.empty,.wall,.empty,.empty,.wall],
                    [.wall,.empty,.wall,.empty,.empty,.collectible,.empty,.empty,.wall,.empty,.wall],
                    [.wall,.empty,.empty,.wall,.empty,.wall,.empty,.wall,.empty,.empty,.wall],
                    [.wall,.empty,.phaseWall,.empty,.phaseWall,.timeDoor,.phaseWall,.empty,.phaseWall,.empty,.wall],
                    [.wall,.empty,.empty,.wall,.empty,.wall,.empty,.wall,.empty,.empty,.wall],
                    [.wall,.empty,.wall,.empty,.empty,.collectible,.empty,.empty,.wall,.empty,.wall],
                    [.wall,.empty,.empty,.wall,.empty,.wall,.empty,.wall,.empty,.empty,.wall],
                    [.wall,.empty,.phaseWall,.empty,.phaseWall,.empty,.phaseWall,.empty,.phaseWall,.empty,.wall],
                    [.wall,.laser,.laser,.laser,.laser,.laser,.laser,.laser,.laser,.laser,.wall],
                    [.wall,.empty,.empty,.empty,.empty,.exit,.empty,.empty,.empty,.empty,.wall],
                    [.wall,.wall,.wall,.wall,.wall,.wall,.wall,.wall,.wall,.wall,.wall],
                ],
                timeDoorPeriod: 10, teleportPairs: [], laserRows: [2, 12],
                collectibles: [TilePos(col: 5, row: 5), TilePos(col: 5, row: 9)],
                title: "Phase Grid", difficulty: .extreme
            ),
        ]
    }

    // MARK: Chapter 6 — Void Protocol (extreme)
    static func chapter6() -> [StageBlueprint] {
        [
            StageBlueprint(
                id: 24, chapter: 6, cols: 11, rows: 17, blinkLimit: 10,
                tiles: [
                    [.wall,.wall,.wall,.wall,.wall,.wall,.wall,.wall,.wall,.wall,.wall],
                    [.wall,.player,.empty,.empty,.empty,.empty,.empty,.empty,.empty,.empty,.wall],
                    [.wall,.empty,.phaseWall,.wall,.wall,.wall,.wall,.wall,.phaseWall,.empty,.wall],
                    [.wall,.laser,.laser,.laser,.laser,.laser,.laser,.laser,.laser,.laser,.wall],
                    [.wall,.empty,.empty,.empty,.empty,.collectible,.empty,.empty,.empty,.empty,.wall],
                    [.wall,.empty,.wall,.wall,.wall,.wall,.wall,.wall,.wall,.empty,.wall],
                    [.wall,.empty,.wall,.phaseWall,.empty,.timeDoor,.empty,.phaseWall,.wall,.empty,.wall],
                    [.wall,.empty,.wall,.empty,.wall,.wall,.wall,.empty,.wall,.empty,.wall],
                    [.wall,.empty,.wall,.empty,.wall,.empty,.wall,.empty,.wall,.empty,.wall],
                    [.wall,.empty,.wall,.empty,.wall,.empty,.wall,.empty,.wall,.empty,.wall],
                    [.wall,.empty,.wall,.wall,.wall,.wall,.wall,.wall,.wall,.empty,.wall],
                    [.wall,.empty,.empty,.empty,.empty,.collectible,.empty,.empty,.empty,.empty,.wall],
                    [.wall,.laser,.laser,.laser,.laser,.laser,.laser,.laser,.laser,.laser,.wall],
                    [.wall,.empty,.empty,.empty,.empty,.empty,.empty,.empty,.empty,.empty,.wall],
                    [.wall,.wall,.wall,.ghostBridge,.wall,.wall,.wall,.ghostBridge,.wall,.wall,.wall],
                    [.wall,.empty,.empty,.empty,.empty,.exit,.empty,.empty,.empty,.empty,.wall],
                    [.wall,.wall,.wall,.wall,.wall,.wall,.wall,.wall,.wall,.wall,.wall],
                ],
                timeDoorPeriod: 8, teleportPairs: [], laserRows: [3, 12],
                collectibles: [TilePos(col: 5, row: 4), TilePos(col: 5, row: 11)],
                title: "Deep Dive", difficulty: .extreme
            ),
            StageBlueprint(
                id: 25, chapter: 6, cols: 11, rows: 17, blinkLimit: 11,
                tiles: [
                    [.wall,.wall,.wall,.wall,.wall,.wall,.wall,.wall,.wall,.wall,.wall],
                    [.wall,.player,.empty,.empty,.empty,.empty,.empty,.empty,.empty,.empty,.wall],
                    [.wall,.laser,.laser,.laser,.laser,.laser,.laser,.laser,.laser,.laser,.wall],
                    [.wall,.empty,.empty,.phaseWall,.empty,.empty,.empty,.phaseWall,.empty,.empty,.wall],
                    [.wall,.empty,.wall,.empty,.wall,.wall,.wall,.empty,.wall,.empty,.wall],
                    [.wall,.empty,.wall,.empty,.wall,.collectible,.wall,.empty,.wall,.empty,.wall],
                    [.wall,.empty,.wall,.empty,.wall,.wall,.wall,.empty,.wall,.empty,.wall],
                    [.wall,.empty,.empty,.phaseWall,.empty,.timeDoor,.empty,.phaseWall,.empty,.empty,.wall],
                    [.wall,.wall,.wall,.wall,.wall,.empty,.wall,.wall,.wall,.wall,.wall],
                    [.wall,.empty,.empty,.empty,.empty,.empty,.empty,.empty,.empty,.empty,.wall],
                    [.wall,.empty,.teleport,.wall,.wall,.wall,.wall,.wall,.teleport,.empty,.wall],
                    [.wall,.empty,.empty,.empty,.empty,.collectible,.empty,.empty,.empty,.empty,.wall],
                    [.wall,.empty,.phaseWall,.wall,.wall,.wall,.wall,.wall,.phaseWall,.empty,.wall],
                    [.wall,.empty,.empty,.empty,.empty,.empty,.empty,.empty,.empty,.empty,.wall],
                    [.wall,.laser,.laser,.laser,.laser,.laser,.laser,.laser,.laser,.laser,.wall],
                    [.wall,.empty,.empty,.empty,.empty,.exit,.empty,.empty,.empty,.empty,.wall],
                    [.wall,.wall,.wall,.wall,.wall,.wall,.wall,.wall,.wall,.wall,.wall],
                ],
                timeDoorPeriod: 9,
                teleportPairs: [(TilePos(col: 2, row: 10), TilePos(col: 8, row: 10))],
                laserRows: [2, 14],
                collectibles: [TilePos(col: 5, row: 5), TilePos(col: 5, row: 11)],
                title: "Zero Point", difficulty: .extreme
            ),
            StageBlueprint(
                id: 26, chapter: 6, cols: 11, rows: 17, blinkLimit: 12,
                tiles: [
                    [.wall,.wall,.wall,.wall,.wall,.wall,.wall,.wall,.wall,.wall,.wall],
                    [.wall,.player,.empty,.empty,.empty,.empty,.empty,.empty,.empty,.empty,.wall],
                    [.wall,.empty,.phaseWall,.wall,.wall,.wall,.wall,.wall,.phaseWall,.empty,.wall],
                    [.wall,.empty,.empty,.empty,.empty,.collectible,.empty,.empty,.empty,.empty,.wall],
                    [.wall,.laser,.laser,.laser,.laser,.laser,.laser,.laser,.laser,.laser,.wall],
                    [.wall,.empty,.empty,.phaseWall,.empty,.empty,.empty,.phaseWall,.empty,.empty,.wall],
                    [.wall,.empty,.wall,.empty,.teleport,.wall,.teleport,.empty,.wall,.empty,.wall],
                    [.wall,.empty,.wall,.empty,.wall,.wall,.wall,.empty,.wall,.empty,.wall],
                    [.wall,.empty,.wall,.ghostBridge,.wall,.wall,.wall,.ghostBridge,.wall,.empty,.wall],
                    [.wall,.empty,.wall,.empty,.wall,.wall,.wall,.empty,.wall,.empty,.wall],
                    [.wall,.empty,.wall,.empty,.teleport,.wall,.teleport,.empty,.wall,.empty,.wall],
                    [.wall,.empty,.empty,.phaseWall,.empty,.empty,.empty,.phaseWall,.empty,.empty,.wall],
                    [.wall,.laser,.laser,.laser,.laser,.laser,.laser,.laser,.laser,.laser,.wall],
                    [.wall,.empty,.empty,.empty,.empty,.collectible,.empty,.empty,.empty,.empty,.wall],
                    [.wall,.empty,.phaseWall,.wall,.wall,.wall,.wall,.wall,.phaseWall,.empty,.wall],
                    [.wall,.empty,.empty,.empty,.empty,.exit,.empty,.empty,.empty,.empty,.wall],
                    [.wall,.wall,.wall,.wall,.wall,.wall,.wall,.wall,.wall,.wall,.wall],
                ],
                timeDoorPeriod: 0,
                teleportPairs: [
                    (TilePos(col: 4, row: 6), TilePos(col: 4, row: 10)),
                    (TilePos(col: 6, row: 6), TilePos(col: 6, row: 10)),
                ],
                laserRows: [4, 12],
                collectibles: [TilePos(col: 5, row: 3), TilePos(col: 5, row: 13)],
                title: "Mirror Void", difficulty: .extreme
            ),
            StageBlueprint(
                id: 27, chapter: 6, cols: 11, rows: 17, blinkLimit: 9,
                tiles: [
                    [.wall,.wall,.wall,.wall,.wall,.wall,.wall,.wall,.wall,.wall,.wall],
                    [.wall,.player,.empty,.empty,.empty,.empty,.empty,.empty,.empty,.empty,.wall],
                    [.wall,.laser,.laser,.laser,.laser,.laser,.laser,.laser,.laser,.laser,.wall],
                    [.wall,.empty,.phaseWall,.phaseWall,.empty,.empty,.empty,.phaseWall,.phaseWall,.empty,.wall],
                    [.wall,.empty,.empty,.empty,.wall,.wall,.wall,.empty,.empty,.empty,.wall],
                    [.wall,.empty,.empty,.empty,.wall,.collectible,.wall,.empty,.empty,.empty,.wall],
                    [.wall,.empty,.empty,.empty,.wall,.wall,.wall,.empty,.empty,.empty,.wall],
                    [.wall,.empty,.wall,.wall,.empty,.timeDoor,.empty,.wall,.wall,.empty,.wall],
                    [.wall,.empty,.empty,.empty,.wall,.wall,.wall,.empty,.empty,.empty,.wall],
                    [.wall,.empty,.empty,.empty,.wall,.collectible,.wall,.empty,.empty,.empty,.wall],
                    [.wall,.empty,.empty,.empty,.wall,.wall,.wall,.empty,.empty,.empty,.wall],
                    [.wall,.empty,.phaseWall,.phaseWall,.empty,.empty,.empty,.phaseWall,.phaseWall,.empty,.wall],
                    [.wall,.laser,.laser,.laser,.laser,.laser,.laser,.laser,.laser,.laser,.wall],
                    [.wall,.empty,.empty,.ghostBridge,.empty,.empty,.empty,.ghostBridge,.empty,.empty,.wall],
                    [.wall,.empty,.wall,.wall,.wall,.wall,.wall,.wall,.wall,.empty,.wall],
                    [.wall,.empty,.empty,.empty,.empty,.exit,.empty,.empty,.empty,.empty,.wall],
                    [.wall,.wall,.wall,.wall,.wall,.wall,.wall,.wall,.wall,.wall,.wall],
                ],
                timeDoorPeriod: 7, teleportPairs: [], laserRows: [2, 12],
                collectibles: [TilePos(col: 5, row: 5), TilePos(col: 5, row: 9)],
                title: "Abyss", difficulty: .extreme
            ),
            StageBlueprint(
                id: 28, chapter: 6, cols: 11, rows: 17, blinkLimit: 11,
                tiles: [
                    [.wall,.wall,.wall,.wall,.wall,.wall,.wall,.wall,.wall,.wall,.wall],
                    [.wall,.player,.empty,.empty,.empty,.empty,.empty,.empty,.empty,.empty,.wall],
                    [.wall,.empty,.wall,.wall,.wall,.wall,.wall,.wall,.wall,.empty,.wall],
                    [.wall,.empty,.phaseWall,.empty,.teleport,.empty,.teleport,.empty,.phaseWall,.empty,.wall],
                    [.wall,.empty,.wall,.wall,.wall,.wall,.wall,.wall,.wall,.empty,.wall],
                    [.wall,.laser,.laser,.laser,.laser,.laser,.laser,.laser,.laser,.laser,.wall],
                    [.wall,.empty,.wall,.wall,.wall,.wall,.wall,.wall,.wall,.empty,.wall],
                    [.wall,.empty,.empty,.empty,.empty,.collectible,.empty,.empty,.empty,.empty,.wall],
                    [.wall,.wall,.ghostBridge,.wall,.wall,.wall,.wall,.wall,.ghostBridge,.wall,.wall],
                    [.wall,.empty,.empty,.empty,.empty,.collectible,.empty,.empty,.empty,.empty,.wall],
                    [.wall,.empty,.wall,.wall,.wall,.wall,.wall,.wall,.wall,.empty,.wall],
                    [.wall,.laser,.laser,.laser,.laser,.laser,.laser,.laser,.laser,.laser,.wall],
                    [.wall,.empty,.wall,.wall,.wall,.wall,.wall,.wall,.wall,.empty,.wall],
                    [.wall,.empty,.phaseWall,.empty,.teleport,.empty,.teleport,.empty,.phaseWall,.empty,.wall],
                    [.wall,.empty,.wall,.wall,.wall,.wall,.wall,.wall,.wall,.empty,.wall],
                    [.wall,.empty,.empty,.empty,.empty,.exit,.empty,.empty,.empty,.empty,.wall],
                    [.wall,.wall,.wall,.wall,.wall,.wall,.wall,.wall,.wall,.wall,.wall],
                ],
                timeDoorPeriod: 0,
                teleportPairs: [
                    (TilePos(col: 4, row: 3), TilePos(col: 4, row: 13)),
                    (TilePos(col: 6, row: 3), TilePos(col: 6, row: 13)),
                ],
                laserRows: [5, 11],
                collectibles: [TilePos(col: 5, row: 7), TilePos(col: 5, row: 9)],
                title: "Symmetry Break", difficulty: .extreme
            ),
            StageBlueprint(
                id: 29, chapter: 6, cols: 11, rows: 17, blinkLimit: 10,
                tiles: [
                    [.wall,.wall,.wall,.wall,.wall,.wall,.wall,.wall,.wall,.wall,.wall],
                    [.wall,.player,.empty,.empty,.empty,.empty,.empty,.empty,.empty,.empty,.wall],
                    [.wall,.empty,.phaseWall,.wall,.wall,.wall,.wall,.wall,.phaseWall,.empty,.wall],
                    [.wall,.laser,.laser,.laser,.laser,.laser,.laser,.laser,.laser,.laser,.wall],
                    [.wall,.empty,.empty,.empty,.empty,.collectible,.empty,.empty,.empty,.empty,.wall],
                    [.wall,.empty,.phaseWall,.wall,.wall,.timeDoor,.wall,.wall,.phaseWall,.empty,.wall],
                    [.wall,.empty,.empty,.empty,.wall,.empty,.wall,.empty,.empty,.empty,.wall],
                    [.wall,.empty,.wall,.wall,.empty,.empty,.empty,.wall,.wall,.empty,.wall],
                    [.wall,.empty,.empty,.empty,.wall,.empty,.wall,.empty,.empty,.empty,.wall],
                    [.wall,.empty,.phaseWall,.wall,.wall,.timeDoor,.wall,.wall,.phaseWall,.empty,.wall],
                    [.wall,.empty,.empty,.empty,.empty,.collectible,.empty,.empty,.empty,.empty,.wall],
                    [.wall,.laser,.laser,.laser,.laser,.laser,.laser,.laser,.laser,.laser,.wall],
                    [.wall,.empty,.ghostBridge,.wall,.wall,.wall,.wall,.wall,.ghostBridge,.empty,.wall],
                    [.wall,.empty,.empty,.empty,.empty,.empty,.empty,.empty,.empty,.empty,.wall],
                    [.wall,.wall,.wall,.wall,.ghostBridge,.wall,.ghostBridge,.wall,.wall,.wall,.wall],
                    [.wall,.empty,.empty,.empty,.empty,.exit,.empty,.empty,.empty,.empty,.wall],
                    [.wall,.wall,.wall,.wall,.wall,.wall,.wall,.wall,.wall,.wall,.wall],
                ],
                timeDoorPeriod: 6, teleportPairs: [], laserRows: [3, 11],
                collectibles: [TilePos(col: 5, row: 4), TilePos(col: 5, row: 10)],
                title: "Zero Hour", difficulty: .extreme
            ),
            StageBlueprint(
                id: 30, chapter: 6, cols: 11, rows: 17, blinkLimit: 12,
                tiles: [
                    [.wall,.wall,.wall,.wall,.wall,.wall,.wall,.wall,.wall,.wall,.wall],
                    [.wall,.player,.empty,.empty,.empty,.empty,.empty,.empty,.empty,.empty,.wall],
                    [.wall,.laser,.laser,.laser,.laser,.laser,.laser,.laser,.laser,.laser,.wall],
                    [.wall,.empty,.phaseWall,.empty,.phaseWall,.empty,.phaseWall,.empty,.phaseWall,.empty,.wall],
                    [.wall,.empty,.empty,.wall,.empty,.wall,.empty,.wall,.empty,.empty,.wall],
                    [.wall,.empty,.wall,.empty,.empty,.collectible,.empty,.empty,.wall,.empty,.wall],
                    [.wall,.empty,.empty,.wall,.timeDoor,.wall,.timeDoor,.wall,.empty,.empty,.wall],
                    [.wall,.wall,.wall,.wall,.empty,.wall,.empty,.wall,.wall,.wall,.wall],
                    [.wall,.empty,.empty,.empty,.empty,.empty,.empty,.empty,.empty,.empty,.wall],
                    [.wall,.empty,.ghostBridge,.wall,.wall,.wall,.wall,.wall,.ghostBridge,.empty,.wall],
                    [.wall,.empty,.empty,.empty,.empty,.empty,.empty,.empty,.empty,.empty,.wall],
                    [.wall,.empty,.wall,.wall,.teleport,.wall,.teleport,.wall,.wall,.empty,.wall],
                    [.wall,.empty,.empty,.empty,.empty,.collectible,.empty,.empty,.empty,.empty,.wall],
                    [.wall,.empty,.phaseWall,.empty,.phaseWall,.empty,.phaseWall,.empty,.phaseWall,.empty,.wall],
                    [.wall,.laser,.laser,.laser,.laser,.laser,.laser,.laser,.laser,.laser,.wall],
                    [.wall,.empty,.empty,.empty,.empty,.exit,.empty,.empty,.empty,.empty,.wall],
                    [.wall,.wall,.wall,.wall,.wall,.wall,.wall,.wall,.wall,.wall,.wall],
                ],
                timeDoorPeriod: 7,
                teleportPairs: [(TilePos(col: 4, row: 11), TilePos(col: 6, row: 11))],
                laserRows: [2, 14],
                collectibles: [TilePos(col: 5, row: 5), TilePos(col: 5, row: 12)],
                title: "Dark Matter", difficulty: .extreme
            ),
            StageBlueprint(
                id: 31, chapter: 6, cols: 11, rows: 17, blinkLimit: 14,
                tiles: [
                    [.wall,.wall,.wall,.wall,.wall,.wall,.wall,.wall,.wall,.wall,.wall],
                    [.wall,.player,.empty,.empty,.empty,.empty,.empty,.empty,.empty,.empty,.wall],
                    [.wall,.empty,.phaseWall,.wall,.wall,.wall,.wall,.wall,.phaseWall,.empty,.wall],
                    [.wall,.laser,.laser,.laser,.laser,.laser,.laser,.laser,.laser,.laser,.wall],
                    [.wall,.empty,.empty,.phaseWall,.empty,.collectible,.empty,.phaseWall,.empty,.empty,.wall],
                    [.wall,.empty,.wall,.empty,.wall,.wall,.wall,.empty,.wall,.empty,.wall],
                    [.wall,.empty,.wall,.empty,.teleport,.wall,.teleport,.empty,.wall,.empty,.wall],
                    [.wall,.empty,.wall,.empty,.wall,.wall,.wall,.empty,.wall,.empty,.wall],
                    [.wall,.wall,.ghostBridge,.wall,.wall,.wall,.wall,.wall,.ghostBridge,.wall,.wall],
                    [.wall,.empty,.empty,.empty,.empty,.collectible,.empty,.empty,.empty,.empty,.wall],
                    [.wall,.empty,.wall,.empty,.wall,.wall,.wall,.empty,.wall,.empty,.wall],
                    [.wall,.empty,.wall,.empty,.teleport,.wall,.teleport,.empty,.wall,.empty,.wall],
                    [.wall,.empty,.wall,.empty,.wall,.timeDoor,.wall,.empty,.wall,.empty,.wall],
                    [.wall,.laser,.laser,.laser,.laser,.laser,.laser,.laser,.laser,.laser,.wall],
                    [.wall,.empty,.empty,.phaseWall,.empty,.empty,.empty,.phaseWall,.empty,.empty,.wall],
                    [.wall,.empty,.empty,.empty,.empty,.exit,.empty,.empty,.empty,.empty,.wall],
                    [.wall,.wall,.wall,.wall,.wall,.wall,.wall,.wall,.wall,.wall,.wall],
                ],
                timeDoorPeriod: 11,
                teleportPairs: [
                    (TilePos(col: 4, row: 6), TilePos(col: 4, row: 11)),
                    (TilePos(col: 6, row: 6), TilePos(col: 6, row: 11)),
                ],
                laserRows: [3, 13],
                collectibles: [TilePos(col: 5, row: 4), TilePos(col: 5, row: 9)],
                title: "Singularity", difficulty: .extreme
            ),
        ]
    }

    // MARK: Chapter 7 — Temporal Drift (showcases time-driven mechanics)
    // These stages exercise the new pulsing lasers and moving blocks, where the
    // *length* of a blink — not just the act of blinking — decides the outcome.
    static func chapter7() -> [StageBlueprint] {
        [
            // Stage 32 — Pulse Window: lasers flash on/off on a world-time cycle.
            // Hold the blink long enough to reopen during an OFF phase, then walk.
            StageBlueprint(
                id: 32, chapter: 7, cols: 7, rows: 11, blinkLimit: 8,
                tiles: [
                    [.wall,.wall,.wall,.wall,.wall,.wall,.wall],
                    [.wall,.player,.empty,.empty,.empty,.empty,.wall],
                    [.wall,.empty,.empty,.empty,.empty,.empty,.wall],
                    [.wall,.laser,.laser,.laser,.laser,.laser,.wall],
                    [.wall,.empty,.empty,.collectible,.empty,.empty,.wall],
                    [.wall,.empty,.empty,.empty,.empty,.empty,.wall],
                    [.wall,.laser,.laser,.laser,.laser,.laser,.wall],
                    [.wall,.empty,.empty,.empty,.empty,.empty,.wall],
                    [.wall,.wall,.empty,.wall,.wall,.wall,.wall],
                    [.wall,.empty,.empty,.exit,.empty,.empty,.wall],
                    [.wall,.wall,.wall,.wall,.wall,.wall,.wall],
                ],
                timeDoorPeriod: 0, teleportPairs: [], laserRows: [3, 6],
                collectibles: [TilePos(col: 3, row: 4)],
                title: "Pulse Window", difficulty: .medium,
                laserPeriod: 3.0
            ),
            // Stage 33 — Sliding Gate: a block ping-pongs across the only corridor.
            // It moves only while you blink; time your hold so it parks aside.
            StageBlueprint(
                id: 33, chapter: 7, cols: 9, rows: 11, blinkLimit: 9,
                tiles: [
                    [.wall,.wall,.wall,.wall,.wall,.wall,.wall,.wall,.wall],
                    [.wall,.player,.empty,.empty,.empty,.empty,.empty,.empty,.wall],
                    [.wall,.wall,.wall,.wall,.wall,.wall,.wall,.empty,.wall],
                    [.wall,.moverTrack,.moverTrack,.moverTrack,.moverTrack,.moverTrack,.wall,.empty,.wall],
                    [.wall,.empty,.empty,.empty,.collectible,.empty,.wall,.empty,.wall],
                    [.wall,.empty,.wall,.wall,.wall,.wall,.wall,.empty,.wall],
                    [.wall,.empty,.moverTrack,.moverTrack,.moverTrack,.moverTrack,.moverTrack,.empty,.wall],
                    [.wall,.empty,.empty,.empty,.empty,.empty,.empty,.empty,.wall],
                    [.wall,.wall,.wall,.empty,.wall,.wall,.wall,.wall,.wall],
                    [.wall,.empty,.empty,.exit,.empty,.empty,.empty,.empty,.wall],
                    [.wall,.wall,.wall,.wall,.wall,.wall,.wall,.wall,.wall],
                ],
                timeDoorPeriod: 0, teleportPairs: [], laserRows: [],
                collectibles: [TilePos(col: 4, row: 4)],
                title: "Sliding Gate", difficulty: .hard,
                moverTracks: [
                    MoverTrack(path: [
                        TilePos(col: 1, row: 3), TilePos(col: 2, row: 3),
                        TilePos(col: 3, row: 3), TilePos(col: 4, row: 3),
                        TilePos(col: 5, row: 3)
                    ], stepPeriod: 6.0),
                    MoverTrack(path: [
                        TilePos(col: 6, row: 6), TilePos(col: 5, row: 6),
                        TilePos(col: 4, row: 6), TilePos(col: 3, row: 6),
                        TilePos(col: 2, row: 6)
                    ], stepPeriod: 5.0),
                ]
            ),
            // Stage 34 — Drift Lock: pulsing lasers AND a sliding block at once.
            // One blink length must satisfy both clocks — the chapter's capstone.
            StageBlueprint(
                id: 34, chapter: 7, cols: 9, rows: 13, blinkLimit: 12,
                tiles: [
                    [.wall,.wall,.wall,.wall,.wall,.wall,.wall,.wall,.wall],
                    [.wall,.player,.empty,.empty,.empty,.empty,.empty,.empty,.wall],
                    [.wall,.laser,.laser,.laser,.laser,.laser,.laser,.laser,.wall],
                    [.wall,.empty,.empty,.empty,.empty,.empty,.empty,.empty,.wall],
                    [.wall,.moverTrack,.moverTrack,.moverTrack,.moverTrack,.moverTrack,.moverTrack,.moverTrack,.wall],
                    [.wall,.empty,.empty,.empty,.collectible,.empty,.empty,.empty,.wall],
                    [.wall,.wall,.wall,.wall,.empty,.wall,.wall,.wall,.wall],
                    [.wall,.empty,.empty,.empty,.empty,.empty,.empty,.empty,.wall],
                    [.wall,.laser,.laser,.laser,.laser,.laser,.laser,.laser,.wall],
                    [.wall,.empty,.empty,.empty,.collectible,.empty,.empty,.empty,.wall],
                    [.wall,.empty,.wall,.wall,.wall,.wall,.wall,.empty,.wall],
                    [.wall,.empty,.empty,.empty,.exit,.empty,.empty,.empty,.wall],
                    [.wall,.wall,.wall,.wall,.wall,.wall,.wall,.wall,.wall],
                ],
                timeDoorPeriod: 0, teleportPairs: [], laserRows: [2, 8],
                collectibles: [TilePos(col: 4, row: 5), TilePos(col: 4, row: 9)],
                title: "Drift Lock", difficulty: .extreme,
                laserPeriod: 2.5,
                moverTracks: [
                    MoverTrack(path: [
                        TilePos(col: 1, row: 4), TilePos(col: 2, row: 4),
                        TilePos(col: 3, row: 4), TilePos(col: 4, row: 4),
                        TilePos(col: 5, row: 4), TilePos(col: 6, row: 4),
                        TilePos(col: 7, row: 4)
                    ], stepPeriod: 4.0)
                ]
            ),
        ]
    }

    static func stage(id: Int) -> StageBlueprint? {
        all().first { $0.id == id }
    }
}