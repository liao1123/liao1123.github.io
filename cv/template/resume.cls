\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{resume}[2026/12/12 Single-page academic CV]
\LoadClass[11pt,letterpaper]{article}

\RequirePackage[T1]{fontenc}
\RequirePackage[utf8]{inputenc}
\RequirePackage{charter}
\RequirePackage[letterpaper,margin=2cm,nohead]{geometry}
\RequirePackage{xcolor}
\RequirePackage{tabularx}
\RequirePackage{enumitem}
\RequirePackage{titlesec}
\RequirePackage{needspace}
\RequirePackage[unicode]{hyperref}
\input{glyphtounicode}
\pdfgentounicode=1

\definecolor{cvlink}{RGB}{23,111,192}
\hypersetup{
  colorlinks=true,
  urlcolor=cvlink,
  linkcolor=cvlink,
  pdftitle={Xinyang Liao - Academic CV},
  pdfauthor={Xinyang Liao},
  pdfsubject={Trustworthy AI and Safety Evaluation},
  pdflang={en-US}
}

\pagestyle{empty}
\setlength{\parindent}{0pt}
\setlength{\parskip}{0pt}
\setlength{\topskip}{0pt}
\urlstyle{same}
\raggedright

\titleformat{\section}{\large\bfseries}{}{0pt}{}[\vspace{1pt}\titlerule]
\titlespacing*{\section}{-1pt}{0.3cm}{0.2cm}
\setlist{leftmargin=1.1em,parsep=0pt,partopsep=0pt}
\setlist[enumerate]{label=\arabic*.,labelsep=0.3em,topsep=0pt,itemsep=0.1cm}
\setlist[itemize]{label=\textbullet,labelsep=0.5em,topsep=0.1cm,itemsep=0pt}

\newcommand{\cvsection}[1]{%
  \Needspace{4\baselineskip}%
  \section{#1}%
}

\newcommand{\cventry}[4]{%
  \Needspace{3\baselineskip}%
  \noindent\begin{tabularx}{\textwidth}[t]{@{}>{\raggedright\arraybackslash}X@{\hspace{1em}}r@{}}%
    \textbf{#1}, #2 & #3\\%
  \end{tabularx}\par%
  \begin{itemize}
    \item #4
  \end{itemize}
}

\newcommand{\cvsep}{\enspace\textbar\enspace}
\newcommand{\cvheader}[2]{%
  {\centering
    {\fontsize{25}{25}\selectfont #1\par}%
    \vspace{10pt}%
    {\small #2\par}%
  }%
  \vspace{-3.5pt}%
}

\newcommand{\cvauthor}[1]{\underline{\textbf{#1}}}
\newcommand{\publication}[4]{%
  \Needspace{6\baselineskip}%
  \item \textbf{#1}\par
  #2\par
  \vspace{1.5pt}%
  #3\par
  % The summary bullet shares the number column with the paper above it.
  \begin{itemize}[leftmargin=0pt]
    \item #4
  \end{itemize}
}
