# XeLaTeX -> PDF, mọi biểu mẫu, file tạm ở build/
$pdf_mode = 5;
$xelatex = 'xelatex -synctex=1 -interaction=nonstopmode -file-line-error %O %S';
$out_dir = 'build';
@default_files = ('bmths-10-phieu-dang-ky-bao-ve-de-an.tex', 'bmths-11-thong-tin-de-an.tex', 'bmths-12-ly-lich-khoa-hoc.tex', 'bmths-13-xac-nhan-chinh-sua-de-an.tex', 'bmths-50-nhan-xet-de-an-nhd.tex');
ensure_path('TEXINPUTS', './style//');
