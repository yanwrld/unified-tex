% studyguide.cls -- unified study-guide class, v0.3
%   \documentclass[layout=concept|applied|survey]{studyguide}      (optional: font=lmsans|newcent|fira)
% Three layouts:
%   concept = soft and rounded (framed boxes, sans), applied = classic textbook (Century Schoolbook),
%   survey  = flat, dense two-column notes (Fira Sans).
% The body teaches. examnote/pitfall written inside topics are collected into an
% "Exam preparation" part printed after the content.
\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{studyguide}[2026/12/10 v0.3 unified study guides]

%======================================================================
% Options
%======================================================================
\RequirePackage{kvoptions}
\SetupKeyvalOptions{family=sg,prefix=sg@opt@}
\DeclareStringOption[concept]{layout}
\DeclareStringOption{font}
\ProcessKeyvalOptions*
\let\sg@layout\sg@opt@layout
\newif\ifsg@concept \newif\ifsg@applied \newif\ifsg@survey
\@ifundefined{sg@\sg@layout true}
  {\ClassError{studyguide}{Unknown layout=\sg@layout}{Use concept, applied or survey.}}
  {\csname sg@\sg@layout true\endcsname}
\ifx\sg@opt@font\@empty
  \ifsg@applied\def\sg@fontname{newcent}\else\ifsg@survey\def\sg@fontname{fira}\else\def\sg@fontname{lmsans}\fi\fi
\else\let\sg@fontname\sg@opt@font\fi

\ifsg@survey \LoadClass[10pt,letterpaper,twocolumn]{article}
\else \LoadClass[11pt,letterpaper]{article}\fi

%======================================================================
% Packages
%======================================================================
\RequirePackage{amsmath,mathtools}
\input{sg-fonts.tex}
\RequirePackage[dvipsnames]{xcolor}
\input{sg-palette.tex}
% Colours: each layout has its own palette (see sg-palette.tex).
\providecommand{\sgr}[1]{#1pt}  % corner radius; applied and survey set it to 0 (square)
\RequirePackage{tikz,pgfplots}
\input{sg-figures.tex}
% figure text: single-column layouts one size up; survey columns between the two
\ifsg@survey
  \tikzset{every picture/.append style={font=\small}, lbl/.style={font=\small}, sm/.style={font=\footnotesize},
    note/.style={font=\footnotesize, text=sg-muted}}
  \pgfplotsset{every axis/.append style={label style={font=\small}, tick label style={font=\footnotesize}}}
\fi
\ifsg@survey\else
  \pgfplotsset{every axis/.append style={label style={font=\small}, tick label style={font=\footnotesize}}}
  \tikzset{every picture/.append style={font=\small}, lbl/.style={font=\small}, sm/.style={font=\footnotesize},
    note/.style={font=\footnotesize, text=sg-muted}}
\fi
\RequirePackage[most]{tcolorbox}
\RequirePackage{adjustbox,enumitem,booktabs,tabularx,array,multicol,titlesec,fancyhdr,needspace,lastpage}
\RequirePackage{siunitx}
% Units: in maths they are set in the maths roman (upright CM); in running text, in the text font.
\sisetup{mode=match, reset-math-version=true, reset-text-family=false, retain-explicit-plus=true,
  reset-text-series=false, reset-text-shape=false}   % units follow bold titles and italic labels
\RequirePackage{microtype}
\RequirePackage[hidelinks]{hyperref}

\ifsg@survey
  \RequirePackage[margin=0.6in,top=0.75in,bottom=0.65in,headsep=10pt,headheight=14pt]{geometry}
  \setlength{\columnsep}{0.28in}
\else
  \RequirePackage[margin=2.1cm,headheight=14pt]{geometry}
\fi

\color{sg-ink}
\setlength{\parindent}{0pt}
\ifsg@survey \setlength{\parskip}{3pt}
\else\ifsg@applied \setlength{\parskip}{7pt plus 2pt}\linespread{1.1}
\else \setlength{\parskip}{6pt plus 1pt}\linespread{1.06}\fi\fi
\ifsg@survey
  \setlist{nosep,leftmargin=1.1em,itemsep=1pt,topsep=2pt}\setlist[enumerate]{leftmargin=1.4em}
  \renewcommand{\arraystretch}{1.15}
\else\ifsg@applied
  \setlist{itemsep=4pt,topsep=4pt,parsep=0pt,leftmargin=1.4em}
  \renewcommand{\arraystretch}{1.3}
\else
  \setlist{itemsep=2pt,topsep=2pt,parsep=0pt,leftmargin=1.4em}\fi
  \renewcommand{\arraystretch}{1.25}
\fi
\emergencystretch=1.5em
% headings never end a page: move to the next page unless some content fits below them
\RequirePackage{etoolbox}
\AtEndPreamble{\pretocmd{\section}{\par\needspace{10\baselineskip}}{}{}
  \pretocmd{\subsection}{\par\needspace{9\baselineskip}}{}{}}
\raggedbottom
\newcolumntype{L}{>{\raggedright\arraybackslash}X}
\newcolumntype{C}{>{\centering\arraybackslash}X}

%======================================================================
% Metadata
%======================================================================
\def\sg@course{COURSE}\def\sg@title{Study guide}\def\sg@term{}\def\sg@scope{}
\def\sg@papers{}\def\sg@papernote{}\def\sg@note{}\def\sg@subtitle{}
\pgfkeys{/sg/setup/.cd,
  course/.store in=\sg@course, title/.store in=\sg@title, subtitle/.store in=\sg@subtitle,
  term/.store in=\sg@term, scope/.store in=\sg@scope, papers/.store in=\sg@papers,
  papernote/.store in=\sg@papernote, note/.store in=\sg@note}
\newcommand{\guidesetup}[1]{\pgfkeys{/sg/setup/.cd,#1}}

%======================================================================
% Inline helpers
%======================================================================
\newcommand{\aside}[1]{{\small #1}}
\newcommand{\mem}{\ensuremath{^{\star}}}                     % not on the official formula sheet
\newcommand{\nottested}{\enspace{\small\mdseries\itshape(not tested)}}
\newcommand{\answer}[1]{\ensuremath{{\fboxsep=1.6pt\boxed{#1}}}}
\newcommand{\term}[1]{\textbf{#1}}
\newcommand{\sg@termline}{\sg@term\ifx\sg@scope\@empty\else\;$\cdot$\;\sg@scope\fi}  % cover: term [. scope]
\newcommand{\annot}[1]{\text{\small\itshape #1}}   % label beside a displayed formula: && \annot{solid}
\ifsg@survey\renewcommand{\annot}[1]{\text{\footnotesize\itshape #1}}\fi
\newcommand{\sep}{\unskip\enspace\textperiodcentered\enspace\ignorespaces}  % separator in scope lines
\newcommand{\sg@ifempty}[3]{\if\relax\detokenize{#1}\relax#2\else#3\fi}


%======================================================================
% Shared visual components (identical in every layout)
%======================================================================
% running-header field: shrinks to fit a fraction of the text width, so a long title never collides with its neighbour
\newcommand{\sg@hd}[2]{\adjustbox{max width=#1\textwidth}{#2}}
% Each layout defines its own: \sgr{N} (corner radius), \sg@pill, \sg@banner, \sg@partlabel, \sg@examlabel,
% \sg@cover and \sg@contentspage. Concept is soft and rounded, applied is ruled and square, survey is flat and square.
\newsavebox{\sg@bbox}\newdimen\sg@bh
\newcommand{\makecover}{\sg@cover\sg@contentspage{\@starttoc{toc}}}

%======================================================================
% Topic bookkeeping (shared)
%======================================================================
\pgfkeys{/sg/topic/.cd,
  weight/.store in=\sg@t@weight, lec/.store in=\sg@t@lec, freq/.store in=\sg@t@freq,
  label/.store in=\sg@t@label}
\newcounter{sgtopic}
\newcounter{sgpart}
\ifsg@survey\renewcommand{\thesgpart}{\Alph{sgpart}}\else\renewcommand{\thesgpart}{\Roman{sgpart}}\fi
\newcommand{\sg@reftext}[1]{\ifsg@survey p.\,\pageref{#1}\else\S\ref{#1}\fi}

% Frequency entries are written to the aux file: \sg@freqentry{count}{weight}{title}{label}
\ExplSyntaxOn
\seq_new:N \g_sg_freq_seq
\cs_new_protected:Npn \sg@freqentry #1#2#3#4 { \seq_gput_right:Nn \g_sg_freq_seq {{#1}{#2}{#3}{#4}} }
\AtEndDocument{ \cs_gset_protected:Npn \sg@freqentry #1#2#3#4 {} }
\cs_new_protected:Npn \sg@iffreq #1 { \seq_if_empty:NF \g_sg_freq_seq {#1} }
\cs_new_protected:Npn \freqchart {
  \seq_if_empty:NF \g_sg_freq_seq {
    \seq_set_eq:NN \l_tmpa_seq \g_sg_freq_seq
    \seq_sort:Nn \l_tmpa_seq {
      \int_compare:nNnTF { \tl_item:nn {##1} {1} } < { \tl_item:nn {##2} {1} }
        { \sort_return_swapped: } { \sort_return_same: } }
    \int_set:Nn \l_tmpb_int { \tl_if_empty:NTF \sg@papers {0} {\sg@papers} }
    \seq_map_inline:Nn \l_tmpa_seq { \int_set:Nn \l_tmpb_int { \int_max:nn {\l_tmpb_int} {\tl_item:nn {##1}{1}} } }
    \tl_clear:N \l_tmpa_tl
    \seq_map_inline:Nn \l_tmpa_seq
      { \tl_put_right:Nx \l_tmpa_tl { \exp_not:N \sg@freqrow { \int_use:N \l_tmpb_int } \exp_not:n {##1} } }
    \par\vspace{4pt}{\small\noindent
    \begin{tabularx}{\linewidth}{@{}>{\raggedright\arraybackslash}X l r l@{}}
      \toprule
      \textbf{Topic} & \textbf{Section} & \textbf{Papers} & \\ \midrule
      \tl_use:N \l_tmpa_tl
      \bottomrule
    \end{tabularx}\par
    \tl_if_empty:NF \sg@papernote { \vspace{3pt}{\footnotesize\itshape \sg@papernote\par} } }
    \vspace{6pt} } }
\ExplSyntaxOff
\newcommand{\sg@freqrow}[5]{% max, count, weight, title, label
  #4 & \sg@reftext{#5} & #2 of #1 & \sg@dots{#2}{#1}\\}
\newcommand{\sg@dots}[2]{\tikz[baseline=-0.6ex]{\foreach \i in {1,...,#2}{%
  \ifnum\i>#1\relax \draw[sg-rule, fill=white, line width=0.6pt] (\i*0.3,0) circle (1.8pt);%
  \else \fill[sg-exam] (\i*0.3,0) circle (2.1pt);\fi}}}

\newcommand{\sg@freqtext}{\ifx\sg@t@freq\@empty\else
  \sg@t@freq\ifx\sg@papers\@empty\else\,/\,\sg@papers\fi\ papers\fi}

%======================================================================
% Exam collection: examnote / pitfall bodies are stored per topic and printed later
%======================================================================
\ExplSyntaxOn
\tl_new:N \g_sg_exam_tl          % finished blocks
\tl_new:N \g_sg_asked_tl         % current topic: examnote bodies
\tl_new:N \g_sg_traps_tl         % current topic: pitfall bodies
\tl_new:N \g_sg_cur_title_tl
\tl_new:N \g_sg_cur_label_tl
\tl_new:N \g_sg_cur_freq_tl
\cs_new_protected:Npn \sg@closetopic {
  \bool_lazy_and:nnF { \tl_if_empty_p:N \g_sg_asked_tl } { \tl_if_empty_p:N \g_sg_traps_tl }
    { \tl_gput_right:Nx \g_sg_exam_tl { \exp_not:N \sg@examblock
        { \exp_not:V \g_sg_cur_title_tl } { \exp_not:V \g_sg_cur_label_tl } { \exp_not:V \g_sg_cur_freq_tl }
        { \exp_not:V \g_sg_asked_tl } { \exp_not:V \g_sg_traps_tl } } }
  \tl_gclear:N \g_sg_asked_tl \tl_gclear:N \g_sg_traps_tl }
\cs_new_protected:Npn \sg@opentopic #1#2#3 {
  \tl_gset:Nn \g_sg_cur_title_tl {#1} \tl_gset:Nn \g_sg_cur_label_tl {#2} \tl_gset:Nn \g_sg_cur_freq_tl {#3} }
\NewDocumentEnvironment{examnote}{O{} +b}
  { \tl_gput_right:Nn \g_sg_asked_tl { \sg@ifempty{#1}{}{\sg@examsubhead{#1}} #2 } }{}
\NewDocumentEnvironment{pitfall}{O{} +b}
  { \tl_gput_right:Nn \g_sg_traps_tl { \sg@ifempty{#1}{}{\sg@examsubhead{#1}} #2 } }{}
\cs_new_protected:Npn \sg@printexam {
  \sg@closetopic
  \tl_if_empty:NF \g_sg_exam_tl {
    \sg@exampart
    \tl_use:N \g_sg_exam_tl } }
\ExplSyntaxOff
\newcommand{\sg@examsubhead}[1]{\par\textit{#1}\par}

%======================================================================
% \topic, \guidepart, \guidecontent (shared front ends; each layout defines the hooks)
%======================================================================
% \topic[weight=0..3, freq=N, lec=..., label=...]{Title}
\NewDocumentCommand{\topic}{O{}m}{%
  \sg@closetopic
  \pgfkeys{/sg/topic/.cd, weight=2, lec=, freq=, label=, #1}%
  \stepcounter{sgtopic}%
  \ifx\sg@t@label\@empty\edef\sg@t@label{sg@topic@\arabic{sgtopic}}\fi
  \sg@topichead{#2}%
  \label{\sg@t@label}%
  \protected@edef\sg@tmpfreq{\sg@freqtext}%
  \edef\sg@tmp{\noexpand\sg@opentopic{\unexpanded{#2}}{\sg@t@label}{\sg@tmpfreq}}\sg@tmp
  \ifx\sg@t@freq\@empty\else
    \edef\sg@tmp{\noexpand\protected@write\noexpand\@auxout{}{\string\sg@freqentry
      {\sg@t@freq}{\sg@t@weight}{\unexpanded{#2}}{\sg@t@label}}}\sg@tmp
  \fi}

\NewDocumentCommand{\guidepart}{m m}{\sg@closetopic\refstepcounter{sgpart}\sg@parthead{Part \thesgpart}{#1}{#2}}
% \printexamprep places the Exam preparation part at that point (e.g. before past-paper solutions);
% otherwise \guidecontent prints it after the content.
\newif\ifsg@examdone
\newcommand{\printexamprep}{\sg@printexam\global\sg@examdonetrue}
\newcommand{\guidecontent}[1]{\input{#1}\ifsg@examdone\else\sg@printexam\fi}

%======================================================================
% Shared tables and figures
%======================================================================
% \begin{compare}{l L L} header & header \\ \midrule rows \end{compare}
\NewDocumentEnvironment{compare}{m +b}{\par\vspace{2pt}{\small\noindent
  \begin{tabularx}{\linewidth}{@{}#1@{}}\toprule #2\\\bottomrule\end{tabularx}\par}\vspace{3pt}}{}
\NewDocumentEnvironment{notation}{+b}{\begin{compare}{>{\raggedright\arraybackslash}p{0.3\linewidth} L L}
  \textbf{object} & \textbf{this guide / exams} & \textbf{also written}\\\midrule #1\end{compare}}{}

\newcounter{sgfig}
\newcommand{\sg@caption}[1]{\sg@ifempty{#1}{}{\par\vspace{3pt}{\footnotesize
  \ifsg@survey\refstepcounter{sgfig}\textbf{Figure \thesgfig:} \fi#1\par}}}
% figure and caption stay together on one page
\newcommand{\fullfig}[2]{\par\vspace{8pt}\noindent\begin{minipage}{\linewidth}\centering
  \adjustbox{max width=\linewidth}{#1}\sg@caption{#2}\end{minipage}\par\vspace{6pt}}
\ifsg@survey
  \newcommand{\sidefig}[3]{\par #1\par\fullfig{#2}{#3}}
\else
  \newcommand{\sidefig}[3]{\par\vspace{2pt}\noindent
    \begin{minipage}[t]{0.46\linewidth}\vspace{0pt}\setlength{\parskip}{6pt}\tcbset{unbreakable}#1\end{minipage}\hfill
    \begin{minipage}[t]{0.51\linewidth}\vspace{0pt}\centering\adjustbox{max width=\linewidth}{#2}\sg@caption{#3}\end{minipage}\par\vspace{4pt}}
\fi

% self-test items
\newcommand{\qa}[2]{\item #1\\{\color{sg-muted}\itshape #2}}

%======================================================================
% LAYOUT: concept
%======================================================================
\ifsg@concept
  % --- soft and rounded: rounded boxes, circle badges, pill tags, centred cover card
  \newcommand{\sg@partlabel}[1]{#1}\newcommand{\sg@examlabel}{\ensuremath{\star}}
  \newcommand{\sg@pill}[2]{\tcbox[on line, enhanced, colback=#1-soft, colframe=#1, boxrule=0.5pt, arc=4.5pt,
    boxsep=0pt, left=4pt, right=4pt, top=1.8pt, bottom=1.8pt, nobeforeafter, fontupper=\bfseries\color{sg-ink}]{#2}}
  \newcommand{\sg@banner}[3]{\par\noindent
    \sbox\sg@bbox{\parbox[c]{\dimexpr\linewidth-3.4cm\relax}{\raggedright{\LARGE\bfseries #2\par}%
      \ifx\relax\detokenize{#3}\relax\else\vspace{3pt}{\small #3\par}\fi}}%
    \sg@bh=\dimexpr\ht\sg@bbox+\dp\sg@bbox+0.9cm\relax
    \ifdim\sg@bh<2.1cm \sg@bh=2.1cm\fi
    \begin{tikzpicture}
      \fill[sg-accent-soft!60, rounded corners=14pt] (0,0) rectangle (\linewidth,\sg@bh);
      \begin{scope}\clip[rounded corners=14pt] (0,0) rectangle (\linewidth,\sg@bh);
        \fill[sg-key-soft!55] (\linewidth-0.9cm,\sg@bh*0.78) circle (1.25cm);
        \fill[sg-pitfall-soft!55] (\linewidth-2.5cm,0) circle (0.8cm);\end{scope}
      \draw[sg-accent, line width=0.7pt, rounded corners=14pt] (0,0) rectangle (\linewidth,\sg@bh);
      \fill[sg-accent] (1.25cm,\sg@bh/2) circle (0.72cm);
      \node[white, font=\fontsize{17}{19}\selectfont\bfseries] at (1.25cm,\sg@bh/2) {#1};
      \node[anchor=west, inner sep=0pt] at (2.45cm,\sg@bh/2) {\usebox\sg@bbox};
    \end{tikzpicture}\par\vspace{2pt}}
  \newcommand{\sg@cover}{\thispagestyle{empty}%
    \begin{tikzpicture}[remember picture, overlay]
      \fill[sg-key-soft!75] ([shift={(6.3cm,-7.9cm)}]current page.north) circle (1.9cm);
      \fill[sg-pitfall-soft!80] ([shift={(-7.4cm,-18.1cm)}]current page.north) circle (1.25cm);
      \fill[sg-exam-soft!90] ([shift={(7.6cm,-18.0cm)}]current page.north) circle (0.8cm);
      \node[anchor=north, rounded corners=24pt, fill=sg-accent-soft!60, draw=sg-accent, line width=1pt,
        minimum width=\textwidth, minimum height=9.6cm, inner sep=0pt] (card) at ([yshift=-8.2cm]current page.north) {};
      \node[text width=\textwidth-3cm, align=center, inner sep=0pt, text=sg-ink] at (card.center)
        {{\fontsize{42}{46}\selectfont\bfseries\textls[70]{\sg@course}\par}\vspace{14pt}%
         {\color{sg-accent}\rule{2.6cm}{2.4pt}}\par\vspace{14pt}%
         {\LARGE\sg@title\par}\vspace{9pt}%
         {\large\sg@subtitle\ifx\sg@subtitle\@empty\else\;$\cdot$\;\fi\sg@termline\par}};
      \ifx\sg@note\@empty\else
      \node[anchor=north, text width=\textwidth-4cm, align=center, font=\small, text=sg-ink, fill=sg-panel, draw=sg-rule,
        rounded corners=8pt, inner sep=10pt] at ([yshift=-19.1cm]current page.north) {\sg@note};
      \fi
    \end{tikzpicture}\clearpage}
  \newcommand{\sg@contentspage}[1]{\setcounter{tocdepth}{1}%
    {\Large\bfseries Contents\par}\nointerlineskip\vspace{6pt}%
    \hbox to \linewidth{\tikz[baseline=0pt]\draw[sg-accent,line width=2.4pt,line cap=round](1.2pt,0)--(\linewidth-1.2pt,0);}%
    \nointerlineskip\vspace{14pt}#1\clearpage}
  \pagestyle{fancy}\fancyhf{}
  \renewcommand{\headrulewidth}{0.4pt}\renewcommand{\headrule}{{\color{sg-rule}\hrule height 0.4pt}}
  \fancyhead[L]{\sg@hd{0.56}{\small\color{sg-muted}\sg@course\ \MakeLowercase{\sg@title}}}
  \fancyhead[R]{\sg@hd{0.40}{\small\color{sg-muted}\leftmark}}
  \fancyfoot[C]{\small\color{sg-muted}\thepage}
  \renewcommand{\sectionmark}[1]{\markboth{\thesection\quad #1}{}}
  \titleformat{\section}{\normalfont\Large\bfseries}{\thesection}{1em}{}
  \titlespacing*{\section}{0pt}{3.2ex plus 1ex}{1.6ex}
  \titleformat{\subsection}{\normalfont\large\bfseries}{\thesubsection}{1em}{}
  \titlespacing*{\subsection}{0pt}{2.6ex plus 1ex}{1ex}
  \tcbset{enhanced, breakable, boxrule=0.7pt, arc=5pt, left=8pt, right=8pt, top=6pt, bottom=6pt,
    fonttitle=\bfseries, before title={\strut}, toptitle=1pt, bottomtitle=1pt, before skip=10pt, after skip=10pt,
    before upper={\noindent\setlength{\parskip}{5pt}\setlength{\abovedisplayskip}{2pt}\setlength{\abovedisplayshortskip}{0pt}\setlength{\jot}{5pt}}}
  \newtcolorbox{sg@key}[1]{colback=white, colframe=sg-key, colbacktitle=sg-key-soft, coltitle=sg-key-text, title={Key results\sg@ifempty{#1}{}{: #1}}}
  \newtcolorbox{sg@method}[1]{colback=sg-key-soft!30!white, colframe=sg-key, colbacktitle=sg-key-soft, coltitle=sg-key-text, title={Method\sg@ifempty{#1}{}{: #1}}}
  \newtcolorbox{sg@why}[1]{colback=sg-panel, colframe=sg-rule, coltitle=sg-ink, title={Why it works\sg@ifempty{#1}{}{: #1}}}
  \newtcolorbox{sg@asked}{colback=white, colframe=sg-exam, colbacktitle=sg-exam-soft, coltitle=sg-exam-text, title={On past exams}}
  \newtcolorbox{sg@traps}{colback=white, colframe=sg-pitfall, colbacktitle=sg-pitfall-soft, coltitle=sg-pitfall-text, title={Watch out}}
  \newcounter{sgthm}[section]\renewcommand{\thesgthm}{\thesection.\arabic{sgthm}}
  \NewDocumentEnvironment{keyresult}{O{}}{\begin{sg@key}{#1}}{\end{sg@key}}
  \NewDocumentEnvironment{method}{O{}}{\begin{sg@method}{#1}}{\end{sg@method}}
  \NewDocumentEnvironment{derivation}{O{}}{\begin{sg@why}{#1}}{\end{sg@why}}
  \NewDocumentEnvironment{example}{O{}}{\refstepcounter{sgthm}%
    \begin{tcolorbox}[colback=white, colframe=sg-rule, boxrule=0.5pt, left=9pt, right=9pt, top=5pt, bottom=7pt]%
    \textbf{Example \thesgthm}\sg@ifempty{#1}{}{ (#1)}\textbf{.}\ \ignorespaces}{\end{tcolorbox}}
  \NewDocumentEnvironment{definition}{O{}}{\par\refstepcounter{sgthm}%
    \textbf{Definition \thesgthm}\sg@ifempty{#1}{}{ (#1)}\textbf{.}\ \ignorespaces}{\par}
  \NewDocumentEnvironment{selftest}{O{Self-test}}{\subsection*{#1}\begin{enumerate}[itemsep=3pt]}{\end{enumerate}}
  \newcommand{\sg@topichead}[1]{\section{#1}%
    \ifx\sg@t@lec\@empty\else{\small\color{sg-muted}Lectures \sg@t@lec}\par\fi}
  % part banner (shared \sg@banner)
  \newcommand{\sg@parthead}[3]{\clearpage\addcontentsline{toc}{part}{\thesgpart\quad #2}%
    \sg@banner{\sg@partlabel{\thesgpart}}{#2}{#3}}
  % exam part
  \newcommand{\sg@exampart}{\clearpage\addcontentsline{toc}{part}{Exam preparation}%
    \markboth{Exam preparation}{}%
    \sg@banner{\sg@examlabel}{Exam preparation}{What past papers ask about each topic, and the mistakes that cost marks}%
    \sg@iffreq{\subsection*{How often each topic appears}\freqchart}}
  \newcommand{\sg@examblock}[5]{\par\needspace{6\baselineskip}%
    \subsection*{#1\hfill{\normalsize\mdseries\color{sg-muted}\S\ref{#2}\sg@ifempty{#3}{}{\enspace\textperiodcentered\enspace #3}}}%
    \sg@ifempty{#4}{}{\begin{sg@asked}#4\end{sg@asked}}%
    \sg@ifempty{#5}{}{\begin{sg@traps}#5\end{sg@traps}}}
  \renewcommand*\l@part[2]{\addpenalty{-\@highpenalty}\vskip 1.1em plus 1pt
    {\parindent\z@\rightskip\@pnumwidth\parfillskip-\@pnumwidth
     \large\bfseries\leavevmode #1\hfil\hb@xt@\@pnumwidth{\hss #2}\par\nobreak}\vskip 0.25em}
  \renewcommand*\l@section{\@dottedtocline{1}{1.6em}{2.0em}}
\fi

%======================================================================
% LAYOUT: applied
%======================================================================
\ifsg@applied
  % --- classic textbook: square, rule-driven, centred part openers, framed title page
  \renewcommand{\sgr}[1]{0pt}
  \newcommand{\sg@partlabel}[1]{Part #1}\newcommand{\sg@examlabel}{Review}
  \newcommand{\sg@pill}[2]{\tcbox[on line, enhanced, sharp corners, colback=#1-soft, frame hidden, borderline west={2.4pt}{0pt}{#1},
    boxsep=0pt, left=6pt, right=5pt, top=1.8pt, bottom=1.8pt, nobeforeafter, fontupper=\bfseries\scshape\color{sg-ink}]{#2}}
  \newcommand{\sg@arule}[1]{\par\nointerlineskip{\color{sg-accent}\hrule height #1\relax}\nointerlineskip}
  \newcommand{\sg@banner}[3]{\par\vspace{2pt}\sg@arule{2.6pt}\vspace{9pt}%
    {\centering\setlength{\parskip}{0pt}{\small\bfseries\textls[220]{\textsc{#1}}\par}\vspace{4pt}%
     {\huge\bfseries #2\par}%
     \ifx\relax\detokenize{#3}\relax\else\vspace{5pt}{\itshape #3\par}\fi}%
    \vspace{8pt}\sg@arule{0.6pt}\vspace{2pt}}
  \newcommand{\sg@cover}{\thispagestyle{empty}%
    \begin{tikzpicture}[remember picture, overlay]
      \draw[sg-accent, line width=1.6pt] ([shift={(1.5cm,-1.5cm)}]current page.north west) rectangle ([shift={(-1.5cm,1.5cm)}]current page.south east);
      \draw[sg-accent, line width=0.5pt] ([shift={(1.8cm,-1.8cm)}]current page.north west) rectangle ([shift={(-1.8cm,1.8cm)}]current page.south east);
      \node[anchor=north, text width=\paperwidth-7.6cm, align=center, inner sep=0pt, text=sg-ink] at ([yshift=-8.4cm]current page.north)
        {{\fontsize{40}{44}\selectfont\bfseries\textls[70]{\sg@course}\par}\vspace{16pt}%
         {\color{sg-accent}\rule{6.4cm}{2.4pt}}\par\vspace{3pt}{\color{sg-accent}\rule{6.4cm}{0.6pt}}\par\vspace{18pt}%
         {\LARGE\itshape\sg@title\par}\vspace{12pt}%
         {\large\sg@subtitle\ifx\sg@subtitle\@empty\else\par\vspace{4pt}\fi\sg@termline\par}};
      \ifx\sg@note\@empty\else
      \node[anchor=south, text width=\paperwidth-8.4cm, align=center, font=\small\itshape, text=sg-ink, inner sep=0pt]
        at ([yshift=3.6cm]current page.south) {\sg@note};
      \fi
    \end{tikzpicture}\clearpage}
  \newcommand{\sg@contentspage}[1]{\setcounter{tocdepth}{1}%
    {\centering\setlength{\parskip}{0pt}{\Large\bfseries\textls[160]{\textsc{Contents}}\par}\vspace{6pt}}%
     \sg@arule{1.4pt}\vspace{2.5pt}\sg@arule{0.4pt}\vspace{10pt}#1\clearpage}
  \pagestyle{fancy}\fancyhf{}
  \fancyhead[L]{\sg@hd{0.36}{\small\nouppercase{\leftmark}}}
  \fancyhead[C]{\sg@hd{0.24}{\small\bfseries\scshape \sg@course}}
  \fancyhead[R]{\sg@hd{0.36}{\small \sg@title}}
  \fancyfoot[C]{\small Page \thepage\ of \pageref*{LastPage}}
  \renewcommand{\headrulewidth}{0.6pt}\renewcommand{\footrulewidth}{0.4pt}
  \renewcommand{\sectionmark}[1]{\markboth{\thesection\ #1}{}}
  \fancypagestyle{plain}{\fancyhf{}\renewcommand{\headrulewidth}{0pt}\fancyfoot[C]{\small Page \thepage\ of \pageref*{LastPage}}}
  \setcounter{secnumdepth}{2}
  \titleformat{\section}{\large\bfseries\scshape}{\thesection}{0.9em}{}[{\color{sg-accent}\titlerule[0.8pt]}]
  \titlespacing*{\section}{0pt}{26pt plus 4pt}{10pt}
  \titleformat{\subsection}{\normalsize\itshape}{\thesubsection}{0.8em}{}
  \titlespacing*{\subsection}{0pt}{15pt plus 3pt}{5pt}
  % body blocks: a left rule in the semantic colour, tinted for key results
  \newtcolorbox{sg@abox}[3]{enhanced, breakable, sharp corners, frame hidden, boxrule=0pt,
    colback=#1, borderline west={2.6pt}{0pt}{#2}, left=11pt, right=4pt, top=4pt, bottom=4pt,
    before skip=3pt, after skip=8pt,
    before upper={\noindent\setlength{\parskip}{7pt plus 2pt}\setlength{\abovedisplayskip}{3pt}\setlength{\abovedisplayshortskip}{0pt}\setlength{\jot}{5pt}#3}}
  \newenvironment{sg@gsub}[3]{\subsection{#1}\begin{sg@abox}{#2}{#3}{}}{\end{sg@abox}}
  \NewDocumentEnvironment{keyresult}{O{}}{\begin{sg@gsub}{Key results\sg@ifempty{#1}{}{: #1}}{sg-key-soft!22}{sg-key}}{\end{sg@gsub}}
  \NewDocumentEnvironment{method}{O{}}{\begin{sg@gsub}{Method\sg@ifempty{#1}{}{: #1}}{white}{sg-accent}}{\end{sg@gsub}}
  \NewDocumentEnvironment{derivation}{O{}}{\begin{sg@gsub}{Why it works\sg@ifempty{#1}{}{: #1}}{sg-panel}{sg-line}}{\end{sg@gsub}}
  \NewDocumentEnvironment{example}{O{}}{\begin{sg@gsub}{Worked example\sg@ifempty{#1}{}{: #1}}{white}{sg-rule}}{\end{sg@gsub}}
  \NewDocumentEnvironment{definition}{O{}}{\par\sg@ifempty{#1}{}{\textbf{#1.}\ }}{\par}
  \NewDocumentEnvironment{selftest}{O{Self-test}}{\subsection{#1}\begin{enumerate}[itemsep=3pt]}{\end{enumerate}}
  \newcommand{\sg@topichead}[1]{\section{#1}%
    \ifx\sg@t@lec\@empty\else\par\nopagebreak\vspace{-2pt}{\small Lecture notes: \textit{\sg@t@lec}}\par\nopagebreak[4]\fi}
  \newcommand{\sg@parthead}[3]{\clearpage\addcontentsline{toc}{part}{\thesgpart\quad #2}%
    \markboth{Part \thesgpart\quad #2}{}\sg@banner{\sg@partlabel{\thesgpart}}{#2}{#3}}
  \newcommand{\sg@exampart}{\clearpage\addcontentsline{toc}{part}{Exam preparation}\markboth{Exam preparation}{}%
    \sg@banner{\sg@examlabel}{Exam preparation}{What past papers ask about each topic, and the mistakes that cost marks}%
    \sg@iffreq{\vspace{8pt}\subsection*{\textit{How often each topic appears}}\freqchart}}
  \newcommand{\sg@examblock}[5]{\par\needspace{7\baselineskip}\vspace{8pt}%
    {\bfseries\scshape #1}\hfill{\small\S\ref{#2}\sg@ifempty{#3}{}{\enspace\textperiodcentered\enspace #3}}\par\vspace{1pt}%
    {\color{sg-rule}\hrule height 0.5pt}\vspace{5pt}%
    \noindent\begin{minipage}[t]{0.49\textwidth}\vspace{0pt}\sg@ifempty{#4}{}{\sg@pill{sg-exam}{On past exams}\par\vspace{3pt}#4}\end{minipage}\hfill
    \begin{minipage}[t]{0.49\textwidth}\vspace{0pt}\sg@ifempty{#5}{}{\sg@pill{sg-pitfall}{Watch out}\par\vspace{3pt}#5}\end{minipage}\par}
  \renewcommand\l@section{\@dottedtocline{1}{0.4em}{2.0em}}
  \renewcommand\l@part[2]{\addpenalty{-\@highpenalty}\vskip 0.9em plus 0.2em\relax
    {\large\scshape #1\hfill #2}\par\nobreak\vskip 0.2em}
\fi

%======================================================================
% LAYOUT: survey
%======================================================================
\ifsg@survey
  % --- flat and dense: solid banners, square tags, tinted blocks with a top rule, poster cover
  \renewcommand{\sgr}[1]{0pt}
  \newcommand{\sg@partlabel}[1]{#1}\newcommand{\sg@examlabel}{\ensuremath{\star}}
  \newcommand{\sg@pill}[2]{\tcbox[on line, enhanced, sharp corners, colback=#1-soft, frame hidden, boxrule=0pt,
    boxsep=0pt, left=3.5pt, right=3.5pt, top=1.6pt, bottom=1.6pt, nobeforeafter, fontupper=\bfseries\color{sg-ink}]{#2}}
  \newcommand{\sg@banner}[3]{\par\noindent
    \sbox\sg@bbox{\parbox[c]{\dimexpr\linewidth-2cm\relax}{\raggedright{\color{white}\Large\bfseries #2\par}%
      \ifx\relax\detokenize{#3}\relax\else\vspace{1.5pt}{\color{white}\footnotesize #3\par}\fi}}%
    \sg@bh=\dimexpr\ht\sg@bbox+\dp\sg@bbox+0.6cm\relax
    \ifdim\sg@bh<1.5cm \sg@bh=1.5cm\fi
    \begin{tikzpicture}
      \fill[sg-accent] (0,0) rectangle (\linewidth,\sg@bh);
      \fill[sg-accent-soft] (0,0) rectangle (1.4cm,\sg@bh);
      \node[font=\fontsize{21}{23}\selectfont\bfseries, text=sg-ink] at (0.7cm,\sg@bh/2) {#1};
      \node[anchor=west, inner sep=0pt] at (1.7cm,\sg@bh/2) {\usebox\sg@bbox};
      \foreach \c [count=\i from 0] in {sg-key,sg-pitfall,sg-exam,sg-mark}
        \fill[\c] ({\linewidth-(4-\i)*0.7cm},-0.1cm) rectangle ({\linewidth-(3-\i)*0.7cm},0);
    \end{tikzpicture}\par\vspace{2pt}}
  \newcommand{\sg@cover}{\thispagestyle{empty}%
    \begin{tikzpicture}[remember picture, overlay]
      \fill[sg-accent] (current page.north west) rectangle ([yshift=-11.4cm]current page.north east);
      \foreach \c [count=\i from 0] in {sg-key,sg-pitfall,sg-exam,sg-mark}
        \fill[\c] ([shift={({2.2cm+\i*1.5cm},-11.4cm)}]current page.north west) rectangle ++(1.5cm,-0.3cm);
      \node[anchor=south west, text width=\paperwidth-4.4cm, inner sep=0pt, text=white, font=\fontsize{54}{58}\selectfont\bfseries]
        at ([shift={(2.2cm,-7.6cm)}]current page.north west) {\sg@course};
      \node[anchor=north west, text width=\paperwidth-4.4cm, inner sep=0pt, text=white] at ([shift={(2.2cm,-8.1cm)}]current page.north west)
        {{\fontsize{22}{26}\selectfont\sg@title\par}\vspace{8pt}%
         {\large\sg@subtitle\ifx\sg@subtitle\@empty\else\;$\cdot$\;\fi\sg@termline\par}};
      \ifx\sg@note\@empty\else
      \node[anchor=north west, text width=\paperwidth-5.4cm, font=\small, text=sg-ink, fill=sg-panel, inner sep=9pt]
        (sgnote) at ([shift={(2.2cm,-13.4cm)}]current page.north west) {\sg@note};
      \fill[sg-key] (sgnote.north west) rectangle ([xshift=0.09cm]sgnote.south west);
      \fi
    \end{tikzpicture}\clearpage}
  \newcommand{\sg@contentspage}[1]{\setcounter{tocdepth}{1}%
    {\Huge\bfseries Contents\par}\vspace{4pt}{\color{sg-accent}\rule{\linewidth}{4pt}}\par\vspace{12pt}#1\clearpage}
  \newcommand{\sg@parttitle}{}\newcommand{\sg@partletter}{}
  \pagestyle{fancy}\fancyhf{}
  \renewcommand{\headrulewidth}{0.4pt}\renewcommand{\headrule}{{\color{sg-rule}\hrule height 0.4pt}}
  \fancyhead[L]{\sg@hd{0.56}{\small \sg@course\ \textendash\ \sg@title}}
  \fancyhead[R]{\sg@hd{0.40}{\small \sg@partletter\sg@parttitle}}
  \fancyfoot[C]{\small\thepage}
  \setcounter{secnumdepth}{0}
  \titleformat{\section}{\large\bfseries}{}{0pt}{}[{\color{sg-accent}\titlerule[0.8pt]}]
  \titlespacing*{\section}{0pt}{10pt}{4pt}
  \titleformat{\subsection}{\normalsize\bfseries}{}{0pt}{}
  \titlespacing*{\subsection}{0pt}{6pt}{1pt}
  % blocks: left rule in the semantic colour; key results are tinted
  \newtcolorbox{sg@sbox}[3]{enhanced, breakable, sharp corners, frame hidden, boxrule=0pt,
    colback=#1, borderline north={1.6pt}{0pt}{#2}, left=5pt, right=5pt, top=4pt, bottom=3pt,
    before skip=5pt, after skip=5pt,
    before upper={\noindent\setlength{\parskip}{3pt}\setlength{\abovedisplayskip}{2pt}\setlength{\abovedisplayshortskip}{0pt}\setlength{\jot}{3pt}#3}}
  \NewDocumentEnvironment{keyresult}{O{}}{\begin{sg@sbox}{sg-key-soft!24}{sg-key}{\sg@ifempty{#1}{}{\textbf{#1.}\ }}}{\end{sg@sbox}}
  \NewDocumentEnvironment{method}{O{}}{\begin{sg@sbox}{white}{sg-accent}{\textbf{\sg@ifempty{#1}{Method}{#1}.}\ }}{\end{sg@sbox}}
  \NewDocumentEnvironment{derivation}{O{} +b}{}{}
  \NewDocumentEnvironment{example}{O{}}{\begin{sg@sbox}{sg-panel}{sg-line}{\small\textbf{Example\sg@ifempty{#1}{}{ (#1)}.}\ }\small}{\end{sg@sbox}}
  \NewDocumentEnvironment{definition}{O{}}{\par\sg@ifempty{#1}{}{\textbf{#1}:\ }\ignorespaces}{\par}
  \NewDocumentEnvironment{selftest}{O{}}{\section{Self-test\sg@ifempty{#1}{}{: #1}}\small Cover the answers.
    \begin{enumerate}[leftmargin=1.5em,itemsep=2.5pt,topsep=3pt]}{\end{enumerate}}
  \renewcommand{\qa}[2]{\item #1\\{\itshape #2}}
  \newcommand{\sg@topichead}[1]{\section[#1]{\ifx\sg@t@lec\@empty\else\sg@pill{sg-accent}{\small\sg@t@lec}\enspace\fi#1}}
  \newcommand{\sg@parthead}[3]{\clearpage
    \xdef\sg@partletter{Part \thesgpart: }\gdef\sg@parttitle{#2}%
    \addcontentsline{toc}{part}{Part \thesgpart\quad #2}%
    \twocolumn[{\sg@banner{\sg@partlabel{\thesgpart}}{#2}{#3}\vspace{6pt}}]}
  \newcommand{\sg@exampart}{\clearpage\renewcommand{\sg@partletter}{}\renewcommand{\sg@parttitle}{Exam preparation}%
    \addcontentsline{toc}{part}{Exam preparation}%
    \twocolumn[{\sg@banner{\sg@examlabel}{Exam preparation}{What past papers ask about each topic, and the mistakes that cost marks}\vspace{4pt}%
      \sg@iffreq{\raggedright\freqchart}}]}
  \newcommand{\sg@examblock}[5]{\par\needspace{6\baselineskip}%
    \section*{\sg@pill{sg-accent}{\small p.\,\pageref{#2}}\enspace #1\sg@ifempty{#3}{}{{\small\mdseries\enspace\textperiodcentered\enspace #3}}}%
    \sg@ifempty{#4}{}{\sg@pill{sg-exam}{\small On past exams}\par\nopagebreak\vspace{1pt}#4}%
    \sg@ifempty{#5}{}{\par\sg@pill{sg-pitfall}{\small Watch out}\par\nopagebreak\vspace{1pt}#5}}
  \renewcommand{\makecover}{\onecolumn\sg@cover
    \sg@contentspage{\begin{center}\begin{minipage}{0.8\textwidth}\@starttoc{toc}\end{minipage}\end{center}}}
  \renewcommand*\l@part[2]{\addpenalty{-\@highpenalty}\vskip 0.9em\relax
    {\parindent\z@\rightskip\@pnumwidth\parfillskip-\@pnumwidth
     \bfseries\leavevmode #1\hfil\hb@xt@\@pnumwidth{\hss #2}\par\nobreak}\vskip 0.2em}
  \renewcommand*\l@section{\@dottedtocline{1}{1.2em}{0pt}}
\fi

\endinput
