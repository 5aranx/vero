import QtQuick
import QtQuick.Shapes
import qs

Item {
    id: mark

    property color ringColor: Theme.accent
    property color starColor: Theme.text
    // Expressed in the same 24-unit coordinates as the original public property.
    property real strokeWidth: 14 * 24 / 256
    // intro progress, 0..1 each; the resting mark is all three at 1
    property real ringT: 1
    property real starT: 1
    property real dotT: 1

    function play() {
        mark.ringT = 0;
        mark.starT = 0;
        mark.dotT = 0;
        intro.restart();
    }

    implicitWidth: Theme.dp(24)
    implicitHeight: Theme.dp(24)

    // Keep the three progress properties in sync for existing callers.
    ParallelAnimation {
        id: intro

        NumberAnimation {
            target: mark
            property: "ringT"
            from: 0
            to: 1
            duration: Theme.ms(950)
            easing.type: Easing.OutCubic
        }

        SequentialAnimation {
            PauseAnimation {
                duration: Theme.ms(220)
            }

            NumberAnimation {
                target: mark
                property: "starT"
                from: 0
                to: 1
                duration: Theme.durSlowSpatial
                easing.type: Easing.Bezier
                easing.bezierCurve: Theme.curveFastSpatial
            }

        }

        SequentialAnimation {
            PauseAnimation {
                duration: Theme.ms(620)
            }

            NumberAnimation {
                target: mark
                property: "dotT"
                from: 0
                to: 1
                duration: Theme.durDefaultSpatial
                easing.type: Easing.Bezier
                easing.bezierCurve: Theme.curveDefaultSpatial
            }

        }

    }

    Shape {
        width: 256
        height: 256
        preferredRendererType: Shape.CurveRenderer

        // Scale from the vertex (128, 190) as the mark appears.
        x: mark.width * 0.5 * (1 - mark.ringT)
        y: mark.height * (190 / 256) * (1 - mark.ringT)
        transform: Scale {
            xScale: mark.width / 256 * mark.ringT
            yScale: mark.height / 256 * mark.ringT
        }

        ShapePath {
            strokeColor: mark.ringColor
            fillColor: mark.ringColor
            strokeWidth: mark.strokeWidth * 256 / 24
            joinStyle: ShapePath.RoundJoin

            PathSvg {
                path: "M57.56,68.00 L99.56,68.00 L128.00,117.25 L156.44,68.00 L180.44,68.00 L180.44,68.00 L198.44,85.15 L128.00,190.00 Z"
            }
        }

    }
}
