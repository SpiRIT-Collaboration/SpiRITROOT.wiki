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
NotebookDataLength[     25431,        515]
NotebookOptionsPosition[     25846,        504]
NotebookOutlinePosition[     26360,        527]
CellTagsIndexPosition[     26317,        524]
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
    RowBox[{
     RowBox[{"m", " ", "\[Phi]"}], "-", "2.133"}], ",", 
    RowBox[{
     RowBox[{"\[Rho]", " ", 
      RowBox[{"Sin", "[", 
       RowBox[{"\[Phi]", "-", 
        FractionBox["\[Pi]", "2"]}], "]"}]}], "+", "\[Rho]", "-", ".352"}]}], 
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
       RowBox[{"M", "[", "\[Phi]", "]"}]}], 
      RowBox[{"(*", 
       RowBox[{",", 
        RowBox[{"f", "[", "\[Phi]", "]"}], ",", 
        RowBox[{"fM", "[", "\[Phi]", "]"}]}], "*)"}], "}"}], ",", 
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
            RowBox[{"5", ",", "0", ",", "0"}], "}"}]}], "}"}], "]"}]}], "}"}],
       ",", 
      RowBox[{"{", 
       RowBox[{"Green", ",", 
        RowBox[{"Arrow", "[", 
         RowBox[{"{", 
          RowBox[{
           RowBox[{"{", 
            RowBox[{"0", ",", "0", ",", "0"}], "}"}], ",", 
           RowBox[{"{", 
            RowBox[{"0", ",", "5", ",", "0"}], "}"}]}], "}"}], "]"}]}], "}"}],
       ",", 
      RowBox[{"{", 
       RowBox[{"Blue", ",", 
        RowBox[{"Arrow", "[", 
         RowBox[{"{", 
          RowBox[{
           RowBox[{"{", 
            RowBox[{"0", ",", "0", ",", "0"}], "}"}], ",", 
           RowBox[{"{", 
            RowBox[{"0", ",", "0", ",", "5"}], "}"}]}], "}"}], "]"}]}], "}"}],
       ",", 
      RowBox[{"Text", "[", 
       RowBox[{
        RowBox[{"Style", "[", 
         RowBox[{"\"\<x\[Rule]y'\>\"", ",", "Large"}], "]"}], ",", 
        RowBox[{"{", 
         RowBox[{"6.5", ",", "0", ",", "0"}], "}"}]}], "]"}], ",", 
      RowBox[{"Text", "[", 
       RowBox[{
        RowBox[{"Style", "[", 
         RowBox[{"\"\<y\[Rule]z'\>\"", ",", "Large"}], "]"}], ",", 
        RowBox[{"{", 
         RowBox[{"0", ",", "5.5", ",", "0"}], "}"}]}], "]"}], ",", 
      RowBox[{"Text", "[", 
       RowBox[{
        RowBox[{"Style", "[", 
         RowBox[{"\"\<z\[Rule]x'\>\"", ",", "Large"}], "]"}], ",", 
        RowBox[{"{", 
         RowBox[{"0", ",", "0", ",", "6.5"}], "}"}]}], "]"}]}], "}"}], "]"}], 
   ",", 
   RowBox[{"Axes", "\[Rule]", "False"}]}], "]"}]}], "Input", \
"PluginEmbeddedContent"],

Cell[BoxData[
 Graphics3DBox[{{{}, {}, 
    {RGBColor[0.368417, 0.506779, 0.709798], AbsoluteThickness[2], 
     Line3DBox[CompressedData["
1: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
dQ7//z/m/wHJBvR0
      "]]}, 
    {RGBColor[0.880722, 0.611041, 0.142051], AbsoluteThickness[2], 
     Line3DBox[CompressedData["
1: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
      "]]}}, {
    {RGBColor[1, 0, 0], Arrow3DBox[{{0, 0, 0}, {5, 0, 0}}]}, 
    {RGBColor[0, 1, 0], Arrow3DBox[{{0, 0, 0}, {0, 5, 0}}]}, 
    {RGBColor[0, 0, 1], Arrow3DBox[{{0, 0, 0}, {0, 0, 5}}]}, Text3DBox[
     StyleBox["\<\"x\[Rule]y'\"\>",
      StripOnInput->False,
      FontSize->Large], {6.5, 0, 0}], Text3DBox[
     StyleBox["\<\"y\[Rule]z'\"\>",
      StripOnInput->False,
      FontSize->Large], {0, 5.5, 0}], Text3DBox[
     StyleBox["\<\"z\[Rule]x'\"\>",
      StripOnInput->False,
      FontSize->Large], {0, 0, 6.5}]}},
  Axes->False,
  DisplayFunction->Identity,
  FaceGridsStyle->Automatic,
  ImageSize->{816.6827399273961, 461.},
  Method->{},
  PlotRange->{{-4.999999296065853, 9.99999941536586}, {-4.999999296065853, 
   4.999999391056058}, {-0.3519999999999591, 9.64799941536586}},
  PlotRangePadding->{
    Scaled[0.02], 
    Scaled[0.02], 
    Scaled[0.02]},
  Ticks->{Automatic, Automatic, Automatic},
  ViewPoint->{-2.77415058193295, 0.8707479044855833, -1.7308629742400314`},
  ViewVertical->{-0.15339024965367484`, 
   1.4759106873740857`, -0.136925381262865}]], "Output", \
"PluginEmbeddedContent"]
}, Open  ]]
},
WindowSize->{970, 662},
Visible->True,
AuthoredSize->{970, 662},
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
Cell[1486, 35, 3861, 115, 201, "Input"],
Cell[5350, 152, 20480, 349, 461, "Output"]
}, Open  ]]
}
]
*)

(* End of internal cache information *)

(* NotebookSignature HvpYNPVzQbWc2BKP57KNrbk3 *)
