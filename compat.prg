* =====================================================
* Compatibility layer for DOS Clipper -> Harbour/GTWIN
* =====================================================

* Force the Windows native console GT driver.
* This enables: 16-color text attributes, full-screen @..SAY/GET,
* proper READ/INKEY navigation, and box-drawing characters.
REQUEST HB_GT_WIN

* VGAPALETTE(cColor, nRed, nGreen, nBlue)
* DOS function to reprogram VGA DAC registers - no-op on Windows.
* Colors are fixed by the Windows console palette.
PROCEDURE VGAPALETTE( cColor, nRed, nGreen, nBlue )
   HB_SYMBOL_UNUSED( cColor )
   HB_SYMBOL_UNUSED( nRed )
   HB_SYMBOL_UNUSED( nGreen )
   HB_SYMBOL_UNUSED( nBlue )
   RETURN

* DOS hardware font functions - no-op on Windows text console
FUNCTION GETFONT()
   RETURN 0

PROCEDURE FONTSELECT( nFont )
   HB_SYMBOL_UNUSED( nFont )
   RETURN

* DOS parallel-port printer init - no-op on Windows
PROCEDURE PRINTINIT()
   RETURN
