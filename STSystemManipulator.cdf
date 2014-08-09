(* Content-type: application/vnd.wolfram.cdf.text *)

(*** Wolfram CDF File ***)
(* http://www.wolfram.com/cdf *)

(* CreatedBy='Mathematica 10.0' *)

(*************************************************************************)
(*                                                                       *)
(*  The Mathematica License under which this file was created prohibits  *)
(*  restricting third parties in receipt of this file from republishing  *)
(*  or redistributing it by any means, including but not limited to      *)
(*  rights management or terms of use, without the express consent of    *)
(*  Wolfram Research, Inc. For additional information concerning CDF     *)
(*  licensing and redistribution see:                                    *)
(*                                                                       *)
(*        www.wolfram.com/cdf/adopting-cdf/licensing-options.html        *)
(*                                                                       *)
(*************************************************************************)

(*CacheID: 234*)
(* Internal cache information:
NotebookFileLineBreakTest
NotebookFileLineBreakTest
NotebookDataPosition[      1064,         20]
NotebookDataLength[     27810,        554]
NotebookOptionsPosition[     28225,        543]
NotebookOutlinePosition[     28739,        566]
CellTagsIndexPosition[     28696,        563]
WindowFrame->Normal*)

(* Beginning of Notebook Content *)
Notebook[{

Cell[CellGroupData[{
Cell[BoxData[{
 RowBox[{
  RowBox[{"\[Rho]", "=", "5"}], ";"}], "\[IndentingNewLine]", 
 RowBox[{
  RowBox[{"m", "=", "1"}], ";"}], "\[IndentingNewLine]", 
 RowBox[{
  RowBox[{"H", "[", "\[Phi]_", "]"}], ":=", 
  RowBox[{"{", 
   RowBox[{
    RowBox[{"\[Rho]", " ", 
     RowBox[{"Cos", "[", 
      RowBox[{"\[Phi]", "-", 
       FractionBox["\[Pi]", "2"]}], "]"}]}], ",", 
    RowBox[{"m", " ", "\[Phi]"}], ",", 
    RowBox[{
     RowBox[{"\[Rho]", " ", 
      RowBox[{"Sin", "[", 
       RowBox[{"\[Phi]", "-", 
        FractionBox["\[Pi]", "2"]}], "]"}]}], "+", "\[Rho]"}]}], 
   "}"}]}], "\[IndentingNewLine]", 
 RowBox[{
  RowBox[{"M", "[", "\[Phi]_", "]"}], ":=", 
  RowBox[{"{", 
   RowBox[{
    RowBox[{
     RowBox[{"\[Rho]", " ", 
      RowBox[{"Sin", "[", 
       RowBox[{"\[Phi]", "-", 
        FractionBox["\[Pi]", "2"]}], "]"}]}], "+", "\[Rho]"}], ",", 
    RowBox[{"\[Rho]", " ", 
     RowBox[{"Cos", "[", 
      RowBox[{"\[Phi]", "-", 
       FractionBox["\[Pi]", "2"]}], "]"}]}], ",", 
    RowBox[{"m", " ", "\[Phi]"}]}], "}"}]}], "\[IndentingNewLine]", 
 RowBox[{
  RowBox[{"f", "[", "\[Phi]_", "]"}], ":=", 
  RowBox[{"{", 
   RowBox[{"10", ",", " ", 
    RowBox[{"\[Phi]", "-", "\[Pi]"}], ",", 
    RowBox[{"\[Phi]", "+", "20"}]}], "}"}]}], "\[IndentingNewLine]", 
 RowBox[{
  RowBox[{"fM", "[", "\[Phi]_", "]"}], ":=", 
  RowBox[{"{", 
   RowBox[{
    RowBox[{"\[Phi]", "+", "20"}], ",", "10", ",", 
    RowBox[{"\[Phi]", "-", "\[Pi]"}]}], "}"}]}], "\[IndentingNewLine]", 
 RowBox[{"Show", "[", 
  RowBox[{
   RowBox[{"ParametricPlot3D", "[", 
    RowBox[{
     RowBox[{"{", 
      RowBox[{
       RowBox[{"H", "[", "\[Phi]", "]"}], ",", 
       RowBox[{"M", "[", "\[Phi]", "]"}], ",", 
       RowBox[{"f", "[", "\[Phi]", "]"}], ",", 
       RowBox[{"fM", "[", "\[Phi]", "]"}]}], "}"}], ",", 
     RowBox[{"{", 
      RowBox[{"\[Phi]", ",", "0", ",", 
       RowBox[{"2", "\[Pi]"}]}], "}"}]}], "]"}], ",", 
   RowBox[{"Graphics3D", "[", 
    RowBox[{"{", 
     RowBox[{
      RowBox[{"{", 
       RowBox[{"Red", ",", 
        RowBox[{"Arrow", "[", 
         RowBox[{"{", 
          RowBox[{
           RowBox[{"{", 
            RowBox[{"0", ",", "0", ",", "0"}], "}"}], ",", 
           RowBox[{"{", 
            RowBox[{"10", ",", "0", ",", "0"}], "}"}]}], "}"}], "]"}]}], 
       "}"}], ",", 
      RowBox[{"{", 
       RowBox[{"Green", ",", 
        RowBox[{"Arrow", "[", 
         RowBox[{"{", 
          RowBox[{
           RowBox[{"{", 
            RowBox[{"0", ",", "0", ",", "0"}], "}"}], ",", 
           RowBox[{"{", 
            RowBox[{"0", ",", "10", ",", "0"}], "}"}]}], "}"}], "]"}]}], 
       "}"}], ",", 
      RowBox[{"{", 
       RowBox[{"Blue", ",", 
        RowBox[{"Arrow", "[", 
         RowBox[{"{", 
          RowBox[{
           RowBox[{"{", 
            RowBox[{"0", ",", "0", ",", "0"}], "}"}], ",", 
           RowBox[{"{", 
            RowBox[{"0", ",", "0", ",", "10"}], "}"}]}], "}"}], "]"}]}], 
       "}"}], ",", 
      RowBox[{"Text", "[", 
       RowBox[{
        RowBox[{"Style", "[", 
         RowBox[{"\"\<x\>\"", ",", "Large"}], "]"}], ",", 
        RowBox[{"{", 
         RowBox[{"11", ",", "0", ",", "0"}], "}"}]}], "]"}], ",", 
      RowBox[{"Text", "[", 
       RowBox[{
        RowBox[{"Style", "[", 
         RowBox[{"\"\<y\>\"", ",", "Large"}], "]"}], ",", 
        RowBox[{"{", 
         RowBox[{"0", ",", "11", ",", "0"}], "}"}]}], "]"}], ",", 
      RowBox[{"Text", "[", 
       RowBox[{
        RowBox[{"Style", "[", 
         RowBox[{"\"\<z\>\"", ",", "Large"}], "]"}], ",", 
        RowBox[{"{", 
         RowBox[{"0", ",", "0", ",", "11"}], "}"}]}], "]"}]}], "}"}], "]"}]}],
   "]"}]}], "Input", "PluginEmbeddedContent"],

Cell[BoxData[
 Graphics3DBox[{{{}, {}, 
    {RGBColor[0.368417, 0.506779, 0.709798], AbsoluteThickness[2], 
     Line3DBox[CompressedData["
1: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
      "]]}, 
    {RGBColor[0.880722, 0.611041, 0.142051], AbsoluteThickness[2], 
     Line3DBox[CompressedData["
1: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
      "]]}, 
    {RGBColor[0.560181, 0.691569, 0.194885], AbsoluteThickness[2], 
     Line3DBox[CompressedData["
1:eJxN1G1MU2cUB/BL4dKigFEKSOcEdRKbOnyhVKiM51ZXKWQDx1rWbd0cNQMU
Lag4jTBRXgKLMCYQX5B1Y4oDBlhwElzB5waLrLpiIY0hiDoEa1cnadcSpMCY
H2aPJzlffv+T8+nkrFJmp3zJIAiC/7I9iVf1FpWY4L99dpUPfaw7/GXMp155
Rv99m+Yii+703f+efgl4kbhJnb6WRTsUV89UhYIfMLmWVQcw6UAel2UQgd/+
jGOZCPCmrTElht408PkbzRphCEnffPsQe/lJ8PEO++kPfLzo+OTE6MCL4IJ6
b1PFYk86v52pMfSCx64eijj1woNWiNq8Ip6Av5Hn/3W5laCpTvPIc+8otw/U
bZKnP1jA97JIck84uCHz6tMo7TwOSvbzLZeAX+IORu/smcU+h2bT92aCR9Qa
cw7qZzCRn7e9sRQ8dOM7I0G/TOP6jom5iiZwy29i0rt9Cju5/EUb9OAhWdq0
I+UObB/Y5zzyDHzu9rIG2wE7dsi3fBHmJ3B7DvKV7pmexI1rLKHF68F/jTTQ
U9esmFxR2F2ZBN6y9JYmuMeMg2SM1lTVa3uE5z3jsh9jozbrWN934NEluySW
vaP4W2aGvroD3JY5V1lQZsIL1ZJ9bw6Bn9BdEKIX/ZiTFPB3khP8T22srtlT
g59KdHgre4vbqfU75qWn29D1dczAskhwo0QuU6l/R1GCyPh8GbjlCrqyfKsJ
7S4WG3iHX5tvWKmyG0eRkBBtLDoLnqvSSmQ/PEbBaQNs4XXwnT9u+Kiuwowu
M7a93zIMrijVMx4ZrejhoFp5ywXeVczjld+ZRPqxsTsXONFuly990sv+2I66
7nV2GmPAbcL+uLGvHChlJvd466fgmmy/GWXOFFIrQmrFeeCsAvNJZc00qnl+
uarke/Cy82sSgmtmUCzmPDrRAy71KuDqvplFlsNhrfdHwbsS9g9PNs2juE+W
yB/+C/5uLe4baFhA8QUTqXUrY+BOlENUkJmgXIM/bWaIwFVhUp7I6UG1+zgq
+5Xg3ePMaztsDIpTyBVJCsFT2WT4KQ8vKmJdwt2cS+DFiXxBM0FSTv/kdqkO
fLjxn5Q+F0ndGDGzz42DH811pYYuYlKbTRmyIlLo9hYx3/Uhk0XJ/e/+xV0L
nh9fr/65hkVVtSk+NwnA//9j1B9J1qHjEiH1H3fhkLg=
      "]]}, 
    {RGBColor[0.922526, 0.385626, 0.209179], AbsoluteThickness[2], 
     Line3DBox[CompressedData["
1:eJxN1G1MU2cUB/BL4dLiAKMUkM4JzklsquikVKiM51ZXKWSCspZVrdvoMkDR
ghN1ESbKS2QRxgSyTcQqKg4YYEElasHnhhVZdcVCGkOQ6RCsXTdJu5YgBcbI
svRwkv+H88vJyfl0ViqzUz5nEATBn4/nfI53hs+3fIr4r96hEhP8t06v9KE7
fA9+oF8MntH7xKa5wqIdihvfVYaCF4kb1emrWXQgj8syiMAPmVxLqwKYtDWm
xNCdBv5gL8cyFuBN/7zuMHvZKfDZe00aYQhJxycnRgdeAR9tt5/d6eNF57cx
NYZucEGdt6n8DU9aIWr1ingBHvv2QMSZ1x401WEeeuUd5fY38/y/KrMS9OMs
ktwXDt5X+648/bc5HJTs51smATdk3ngZpZ3FPoen0/dngl/l9kfv6JrGRH7e
1obT4BE1xpwv9FO4rn1sprwRPHTDe0NBP01iJ5e/aL0e3HJXTHq3TWB73wHn
sT/BQ7K0acfKHNgh3/RpmJ/A7TMPltbbDtlxwypLaPFa8BzkK903OY7J5YWd
FUngNyMN9MQtKw6SMVpSVeDNS+5rgrvM2KjNOt7z7YI9wnOecdnP8TfMDH1V
O3h0yScSy/5hPFclOfDWALgtc6aioNSEOUkBfyU5wU/qzgvR6178UqLDm9mb
3P67NlbX5KnBd9YwA0sjwam122alZ1tRlCAyPl8GbpTIZSr1L+izYrGBdwTc
ch1dX7bZhISEaEPR9wvm61eo7MZhFJzWxxbeAc9VaSWyi8/RNcaW7c2D4Dsu
rf+ottyMnvarlfdd4IrTesYzoxXpR0YenudEu/12MY9X9nAc3X7c0WGMAZcv
edHN3mVHKVO5J1r2gNuEvXEjRx1IrQipEeeBa7L9ppQ5E6j61bXKkgvgrALz
KWX1JIrFnGcnu8BLz61KCK6eQpYjYS1PhsGlXgVc3dfTKG73YvnTfxbcmXBw
cLxxFsUXjKXWrohx+/s1uKevfg65+i9vZIjAbyoHqCAzQbX5OCp6leCqMClP
5PSgOIVckaQQvHOUeWubjUFFrEl4lHMVPJVNhp/x8KKc/sltUh14cSJf0ESQ
1L0hM/uHUfDBhr9TelwktdGUISsihW7/MteVGrqIScn9H/3BXQ3eLOa7PmSy
qMpWxccmAXh+fJ36x2oW9WuSdeCEBPz/P0b9C/HGkLg=
      "]]}}, {
    {RGBColor[1, 0, 0], Arrow3DBox[{{0, 0, 0}, {10, 0, 0}}]}, 
    {RGBColor[0, 1, 0], Arrow3DBox[{{0, 0, 0}, {0, 10, 0}}]}, 
    {RGBColor[0, 0, 1], Arrow3DBox[{{0, 0, 0}, {0, 0, 10}}]}, Text3DBox[
     StyleBox["\<\"x\"\>",
      StripOnInput->False,
      FontSize->Large], {11, 0, 0}], Text3DBox[
     StyleBox["\<\"y\"\>",
      StripOnInput->False,
      FontSize->Large], {0, 11, 0}], Text3DBox[
     StyleBox["\<\"z\"\>",
      StripOnInput->False,
      FontSize->Large], {0, 0, 11}]}},
  AutomaticImageSize->True,
  Axes->True,
  DisplayFunction->Identity,
  FaceGridsStyle->Automatic,
  ImageSize->{386.76323376759626`, 350.6925660066709},
  Method->{},
  PlotRange->{{-4.999999296065853, 26.283185178951314`}, {-4.999999296065853, 
   10.}, {-3.1415925253615216`, 26.283185178951314`}},
  PlotRangePadding->{
    Scaled[0.02], 
    Scaled[0.02], 
    Scaled[0.02]},
  Ticks->{Automatic, Automatic, Automatic},
  ViewPoint->{-0.9540432844000654, 3.11132562226993, -0.927067572347224},
  ViewVertical->{-0.09263987019253589, 1.577131830108862, 
   0.6886349042197227}]], "Output", "PluginEmbeddedContent"]
}, Open  ]]
},
WindowSize->{696, 552},
Visible->True,
AuthoredSize->{696, 552},
ScrollingOptions->{"HorizontalScrollRange"->Fit,
"VerticalScrollRange"->Fit},
ShowCellBracket->False,
Deployed->True,
CellContext->Notebook,
TrackCellChangeTimes->False,
FrontEndVersion->"10.0 for Mac OS X x86 (32-bit, 64-bit Kernel) (June 27, \
2014)",
StyleDefinitions->"Default.nb"
]
(* End of Notebook Content *)

(* Internal cache information *)
(*CellTagsOutline
CellTagsIndex->{}
*)
(*CellTagsIndex
CellTagsIndex->{}
*)
(*NotebookFileOutline
Notebook[{
Cell[CellGroupData[{
Cell[1486, 35, 3695, 110, 218, "Input"],
Cell[5184, 147, 23025, 393, 351, "Output"]
}, Open  ]]
}
]
*)

(* End of internal cache information *)

(* NotebookSignature 6wpTFwrDkAr3VCKNEdRiELGt *)
