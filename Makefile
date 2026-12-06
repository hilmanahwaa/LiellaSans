
.PHONY: % all clean

truetype   : LiellaSans-Regular.ttf    LiellaSans-Italic.ttf    LiellaSans-Bold.ttf    LiellaSans-BoldItalic.ttf

webfonts   : LiellaSans-Regular.woff   LiellaSans-Italic.woff   LiellaSans-Bold.woff   LiellaSans-BoldItalic.woff

webfonts2  : LiellaSans-Regular.woff2  LiellaSans-Italic.woff2  LiellaSans-Bold.woff2  LiellaSans-BoldItalic.woff2

unifontobj : LiellaSans-Regular.ufo    LiellaSans-Italic.ufo    LiellaSans-Bold.ufo    LiellaSans-BoldItalic.ufo

svg        : LiellaSans-Regular.svg    LiellaSans-Italic.svg    LiellaSans-Bold.svg    LiellaSans-BoldItalic.svg

sfdir      : LiellaSans-Regular.sfdir  LiellaSans-Italic.sfdir  LiellaSans-Bold.sfdir  LiellaSans-BoldItalic.sfdir

%.ttf %.woff %.woff2 %.ufo %.svg: src/%.sfdir dist/
	fontforge -lang=ff -c 'Open($$1); SelectWorthOutputting(); UnlinkReference(); Scale(95, 95); AddExtrema(); RemoveOverlap(); SelectAll(); AutoHint(); AutoInstr(); RoundToInt(); Generate($$2)' $< dist/$@

%.sfdir: src/%.sfd dist/
	fontforge -lang=ff -c 'Open($$1); Save($$2)' $< dist/$@

all: truetype webfonts unifontobj

clean:
	rm -rvf dist/*.ttf dist/*.ufo dist/*.woff

dist/:
	mkdir dist
