% Author: Ever Coarite
% Edited: 15/03/2026

\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{my_cv}[2026/03/15 ATS resume class]

\LoadClass[11pt]{article}

\RequirePackage[T1]{fontenc}
\RequirePackage[utf8]{inputenc}
\RequirePackage[scaled=0.95]{helvet}
\renewcommand{\familydefault}{\sfdefault}
\RequirePackage[margin=0.78in, top=0.72in, bottom=0.78in]{geometry}
\RequirePackage{graphicx}
\RequirePackage{titlesec}
\RequirePackage{enumitem}
\RequirePackage{hyperref}
\RequirePackage{etoolbox}
\RequirePackage{xurl}

\hypersetup{
    hidelinks,
    pdfborder={0 0 0}
}
\urlstyle{same}
\pagestyle{empty}
\raggedbottom
\setlength{\parindent}{0pt}
\setlength{\parskip}{0pt}

\titleformat{\section}
  {\bfseries\large\centering}
  {}{0pt}{\MakeUppercase}
  [\vspace{0.3em}\titleline{\titlerule[0.5pt]}]
\titlespacing*{\section}{0pt}{1.0em}{0.55em}

\newif\ifchinaresume
\chinaresumefalse
\newcounter{resumecontactcount}
\newlength{\chinaheaderphotowidth}
\setlength{\chinaheaderphotowidth}{0.98in}
\newlength{\chinaheaderphotoheight}
\setlength{\chinaheaderphotoheight}{1.18in}
\newlength{\chinaheadergap}
\setlength{\chinaheadergap}{0.28em}
\newlength{\chinaheadernamesep}
\setlength{\chinaheadernamesep}{0.36em}
\newlength{\chinaheaderbottomspace}
\setlength{\chinaheaderbottomspace}{0.16em}
\newlength{\chinaeducationgap}
\setlength{\chinaeducationgap}{0.36em}
\newlength{\chinaexperiencegap}
\setlength{\chinaexperiencegap}{0.42em}
\newlength{\chinaprojectgap}
\setlength{\chinaprojectgap}{0.42em}
\newlength{\chinaskillrowgap}
\setlength{\chinaskillrowgap}{0.06em}
\newlength{\chinabulletitemsep}
\setlength{\chinabulletitemsep}{0.16em}
\newlength{\chinabullettopsep}
\setlength{\chinabullettopsep}{0.22em}

\newcommand{\resumefieldsep}{\enspace|\enspace}

\newcommand{\resumecontactfield}[2]{%
    \ifstrempty{#2}{}{%
        \ifnum\value{resumecontactcount}>0\resumefieldsep\fi
        \stepcounter{resumecontactcount}%
        \textbf{#1:} #2%
    }%
}

\newcommand{\resumeplainfield}[1]{%
    \ifstrempty{#1}{}{%
        \ifnum\value{resumecontactcount}>0\resumefieldsep\fi
        \stepcounter{resumecontactcount}%
        #1%
    }%
}

\newcommand{\applychinaresumestyle}{%
    \chinaresumetrue
    \geometry{a4paper, margin=0.72in, top=0.42in, bottom=0.72in}%
    \titleformat{\section}
      {\bfseries\large}
      {}{0pt}{}
      [\vspace{0.16em}\titleline{\titlerule[0.35pt]}]%
    \titlespacing*{\section}{0pt}{0.88em}{0.48em}%
}

\newcommand{\resumeheader}[4]{%
    \begin{center}
        {\fontsize{24}{28}\selectfont\bfseries\MakeUppercase{#1}\par}
        \vspace{0.45em}
        {\small
        \ifstrempty{#4}{}{#4\par\vspace{0.15em}}%
        \ifstrempty{#3}{}{#3\par\vspace{0.15em}}%
        \ifstrempty{#2}{}{\href{mailto:#2}{#2}\par}%
        }
    \end{center}
    \vspace{0.3em}
}

\newcommand{\chinaresumeheader}[7]{%
    \noindent
    \begin{minipage}[t]{\dimexpr\textwidth-\chinaheaderphotowidth-\chinaheadergap\relax}
        \vspace{0pt}%
        {\fontsize{19}{22}\selectfont\bfseries #1\par}
        \vspace{\chinaheadernamesep}
        {\fontsize{9.5}{11}\selectfont
        \setcounter{resumecontactcount}{0}%
        \ifstrempty{#2}{}{\resumeplainfield{\href{mailto:#2}{#2}}}%
        \ifstrempty{#3}{}{\resumeplainfield{#3}}%
        \ifstrempty{#4}{}{\resumeplainfield{#4}}%
        \par
        \setcounter{resumecontactcount}{0}%
        \ifstrempty{#5}{}{\resumeplainfield{#5}}%
        \ifstrempty{#6}{}{\resumeplainfield{WeChat: #6}}%
        \par}%
    \end{minipage}\hfill
    \begin{minipage}[t]{\chinaheaderphotowidth}
        \vspace{0pt}%
        \raggedleft
        \IfFileExists{#7}{%
            \includegraphics[width=\chinaheaderphotowidth,height=\chinaheaderphotoheight,keepaspectratio]{#7}%
        }{%
            \fbox{%
                \parbox[c][\dimexpr\chinaheaderphotoheight-2\fboxsep-2\fboxrule\relax][c]{\dimexpr\chinaheaderphotowidth-2\fboxsep-2\fboxrule\relax}{%
                    \centering\footnotesize Profile Photo%
                }%
            }%
        }%
    \end{minipage}
    \par\vspace{\chinaheaderbottomspace}
}

\newcommand{\resumeheading}[2]{%
    \noindent\textbf{#1}%
    \ifstrempty{#2}{}{%
        \hfill \ifchinaresume{\fontsize{9.5}{11}\selectfont #2}\else #2\fi
    }%
    \par
}

\newcommand{\educationentry}[5]{%
    \resumeheading{#1}{#3}%
    \ifstrempty{#2}{}{{#2\par}}%
    \ifstrempty{#4}{}{{#4\par}}%
    \ifstrempty{#5}{}{{\textbf{Relevant Coursework:} #5\par}}%
    \ifchinaresume\vspace{\chinaeducationgap}\else\vspace{0.3em}\fi
}

\newcommand{\experienceentry}[4]{%
    \resumeheading{#1}{#3}%
    \ifstrempty{#2}{}{{#2\par}}%
    \ifstrempty{#4}{}{#4}%
    \ifchinaresume\vspace{\chinaexperiencegap}\else\vspace{0.35em}\fi
}

\newcommand{\projectentry}[4]{%
    \resumeheading{#1}{#3}%
    \ifstrempty{#2}{}{{#2\par}}%
    \ifstrempty{#4}{}{#4}%
    \ifchinaresume\vspace{\chinaprojectgap}\else\vspace{0.3em}\fi
}

\newcommand{\skillgroup}[2]{%
    \noindent
    \ifstrempty{#1}{#2}{\textbf{#1:} #2}%
    \par
    \ifchinaresume\vspace{\chinaskillrowgap}\fi
}

\newenvironment{resumebullets}{%
    \ifchinaresume
        \begin{itemize}[leftmargin=1.3em, itemsep=\chinabulletitemsep, topsep=\chinabullettopsep, parsep=0.04em, partopsep=0pt]
    \else
        \begin{itemize}[leftmargin=1.3em, itemsep=0.1em, topsep=0.15em, parsep=0pt, partopsep=0pt]
    \fi
}{%
    \end{itemize}
}

\newcommand{\resumeitem}[1]{\item #1}
