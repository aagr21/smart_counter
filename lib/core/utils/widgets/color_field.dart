import 'package:flex_color_picker/flex_color_picker.dart';
import 'package:flutter/material.dart';

class ColorField extends StatelessWidget {
  const ColorField({
    super.key,
    required this.onColorChanged,
    required this.color,
    required this.borderColor,
  });

  final ValueChanged<Color> onColorChanged;
  final Color color;
  final Color borderColor;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () async {
        final color = await showColorPickerDialog(
          context,
          this.color,
          wheelDiameter: 170,
          pickersEnabled: {
            ColorPickerType.both: false,
            ColorPickerType.accent: false,
            ColorPickerType.primary: false,
            ColorPickerType.bw: false,
            ColorPickerType.custom: false,
            ColorPickerType.wheel: true,
          },
          copyPasteBehavior: ColorPickerCopyPasteBehavior(
            copyButton: true,
            pasteButton: true,
            editFieldCopyButton: true,
            editUsesParsedPaste: true,
            copyTooltip: 'Copiar',
            pasteTooltip: 'Pegar',
          ),
          actionButtons: ColorPickerActionButtons(
            dialogOkButtonLabel: 'Aceptar',
            dialogCancelButtonLabel: 'Cancelar',
          ),
        );
        onColorChanged(color);
      },
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
        decoration: BoxDecoration(
          border: Border.all(color: borderColor),
          borderRadius: BorderRadius.all(Radius.circular(20)),
          color: const Color.fromARGB(18, 239, 236, 236),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: color,
                shape: BoxShape.circle,
                border: Border.all(color: borderColor),
              ),
              child: Center(),
            ),
          ],
        ),
      ),
    );
  }
}
