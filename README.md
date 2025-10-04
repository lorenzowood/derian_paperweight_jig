# John Derian Paperweight Assembly Jig

A 3D-printable assembly jig for creating John Derian-style glass paperweights. This OpenSCAD design helps precisely center and attach artwork to the base of glass hemisphere paperweights.

## What is a John Derian Paperweight?

A John Derian paperweight is a solid glass or crystal hemisphere with artwork glued to its flat base, visible through the glass. The curved glass creates optical distortion, but leaves a small ring around the edge of the base that remains hidden from view—this hidden area is used to attach the artwork and backing material.

## The Jig System

This jig consists of five 3D-printed parts that work together to ensure perfect alignment:

1. **Felt Cutting Jig** - Template for cutting the felt backing to size
2. **Alignment Cup** - Main assembly fixture that holds everything in position
3. **Paper Cutting Jig** - Template for cutting the artwork to size
4. **Paper Insertion Jig** - Centers the artwork on the sticky felt surface
5. **Push Down Cup** - Applies even pressure to adhere the artwork to the felt

<img width="938" height="721" alt="image" src="https://github.com/user-attachments/assets/4c6d77df-b399-4950-a5a1-a96b259f7fba" />

## Assembly Instructions

1. **Cut the felt backing**: Place the felt cutting jig on your sticky-backed felt and cut closely around the inside edge with a sharp knife to create a circular piece.

2. **Position the felt**: Remove the backing paper and place the felt circle sticky-side up in the bottom of the alignment cup.

3. **Cut the artwork**: Use the paper cutting jig as a template to cut your artwork into a circle.

4. **Center the artwork**: Insert the paper insertion jig into the alignment cup. The small pins on the bottom will touch the sticky felt without adhering destructively.

5. **Place the artwork**: Carefully insert the circular artwork into the center of the paper insertion jig, keeping it level. The walls and pins will keep it centered.

6. **Adhere the artwork**: When the artwork is lightly resting on the sticky surface, insert the push down cup into the center and gently apply pressure to flatten and stick the artwork to the felt.

7. **Remove the jigs**: Take out the push down cup and paper insertion jig. Your artwork should now be centered on the felt with a sticky border around the edge.

8. **Attach the hemisphere**: Place the glass hemisphere into the alignment cup with its base parallel to the cup bottom. Apply gentle pressure to adhere the sticky felt border to the glass base.

9. **Final check**: Remove the hemisphere from the cup. The artwork and felt should be firmly attached. Press around the edges with your fingers to ensure complete adhesion.

## Customization

The design includes configurable parameters to accommodate different hemisphere sizes:

- `outerDiameter` - Base diameter of your glass hemisphere (default: 69mm)
- `innerDiameter` - Diameter of the visible artwork area (default: 63mm)
- `wallThickness` - Thickness of the jig walls (default: 5mm)
- `jigHeight` - Height of the cutting jigs (default: 40mm)

The default configuration creates a 3mm-wide hidden border (calculated as `(outerDiameter - innerDiameter) / 2`), which was determined through trial and error to be completely invisible once assembled with a 69mm hemisphere.

## Requirements

- OpenSCAD software to modify and render the design
- 3D printer to fabricate the jig parts
- Glass hemisphere paperweight blank
- Sticky-backed felt
- Artwork sized appropriately for your hemisphere

## License

This design is provided as-is for personal and educational use.
