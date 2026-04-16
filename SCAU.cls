% Contributor: 残橘子
% Email: mingchuanh617@stu.scau.edu.com
% License: LaTeX Project Public License v1.3c
%Github 地址: https://github.com/huangmingchuan5/SCAU-LaTeX-Thesis-Template-for-Graduation-Project.git


\ProvidesClass{SCAU}[2021/02/23 v0.1 Thesis Class of SCAU]
\NeedsTeXFormat{LaTeX2e}

\RequirePackage{kvoptions}
\RequirePackage{etoolbox}
\RequirePackage{calc}

\SetupKeyvalOptions{family=CUC, prefix=CUC@, setkeys=\kvsetkeys}
\newcommand{\ckv}[1]{\kvsetkeys{CUC}{#1}}

% =========================
% Template Options
% =========================
% master=professional|academic
% - professional: 专业学位硕士封面字段（含“专业学位类别/领域”）
% - academic: 学术硕士封面字段（含“学科专业”）
\DeclareStringOption[professional]{master}

\DeclareDefaultOption{%
  \PassOptionsToClass{\CurrentOption}{article}%
}
\ProcessKeyvalOptions*\relax
\LoadClass{article}

% Validate master option early (used by coverpage).
\newif\ifSCAU@professional
\ifdefstring{\CUC@master}{academic}{%
  \SCAU@professionalfalse
}{%
  \ifdefstring{\CUC@master}{professional}{%
    \SCAU@professionaltrue
  }{%
    \ClassWarning{SCAU}{Unknown option master=\CUC@master; using master=professional}%
    \SCAU@professionaltrue
  }%
}

% 设置纸张格式
\RequirePackage[
  a4paper,
  left=2.7cm,right=2.7cm,top=2.5cm,bottom=2.5cm,% 页面设置：上/下2.5cm，左/右2.7cm
  head=1.5cm,                              % 页眉距离页边界 1.5cm
  footskip=1.75cm]{geometry}               % 页脚距离页边界 1.75cm

\RequirePackage{amsthm,amsmath,amssymb,indentfirst,booktabs,multicol,multirow,xcolor,graphicx,fancyhdr,hologo,array,longtable,hyperref}
\RequirePackage{enumitem}
\RequirePackage[absolute,overlay]{textpos}
\setlist{nosep} % 设置列表环境无额外垂直间距，保持与正文行距一致
\setlength{\TPHorizModule}{1mm}
\setlength{\TPVertModule}{1mm}
\textblockorigin{0mm}{0mm}

% 设置目录与引用的超链接（需要编译多次）
\RequirePackage{hyperref}
\hypersetup{
  pdfborder={0 0 0},
  colorlinks=false,linkcolor={blue},urlcolor={blue},filecolor={blue},citecolor={blue},
  linktoc=all,
  hypertexnames=false,
}

%%%%%%%%%%%%%%%%%%%%%% 字体与段落 %%%%%%%%%%%%%%%%%%%%%%

\PassOptionsToPackage{no-math}{fontspec}
\RequirePackage[scheme=plain]{ctex}
\setmainfont{Times New Roman}       %西文字体默认


% 1.5倍行距
\linespread{1.5}

% 段落缩进2字符
\setlength\parindent{2\ccwd}

%%%%%%%%%%%%%%%%%%%%%% 引用格式 %%%%%%%%%%%%%%%%%%%%%%

\RequirePackage{gbt7714}    %用于生成符合中国国家标准 GB/T 7714-2015 的参考文献样式。
\bibliographystyle{gbt7714-author-year}   %作者年份制（不编序号）
\setlength{\bibsep}{0.0pt}              %文献条目之间的垂直间距为 0
\def\bibfont{\songti\zihao{5}}          % 参考文献字号：五号（中文宋体，西文Times New Roman）
\setlength{\bibhang}{2\ccwd}            % 悬挂缩进2字距

% 参考文献标题："参考文献"四字居中，小三号黑体（2019 写作指南）
\renewcommand{\refname}{%
  \makebox[\textwidth][c]{\heiti \zihao{-3} 参考文献}
  \vspace{-0.7cm}
}
\renewcommand\figurename{图}
\renewcommand\tablename{表}

\RequirePackage{caption}
\DeclareCaptionLabelSeparator{onespace}{~~}
\DeclareCaptionLabelSeparator{tablegap}{\space}
\DeclareCaptionLabelSeparator{figuregap}{\space}
\DeclareCaptionFont{scautablecaption}{\songti\rmfamily\zihao{5}\setstretch{1.5}\setlength{\parindent}{0pt}\setlength{\parskip}{0pt}}
\DeclareCaptionFont{scaufigurecaption}{\songti\rmfamily\zihao{5}\setstretch{1.5}\setlength{\parindent}{0pt}\setlength{\parskip}{0pt}}
\captionsetup[table]{
  font=scautablecaption,
  labelfont=normalfont,
  textfont=normalfont,
  justification=centering,
  singlelinecheck=false,
  labelsep=tablegap,
  skip=0pt
}
\captionsetup[figure]{
  font=scaufigurecaption,
  labelfont=normalfont,
  textfont=normalfont,
  justification=centering,
  singlelinecheck=false,
  labelsep=figuregap,
  skip=0pt
}

\renewcommand{\captionfont}{\songti\zihao{5}}

\RequirePackage{booktabs} % 用于美化表格
\RequirePackage{float} % 用于控制表格位置
% Word 模版三线表线宽偏细；过粗会显得“硬”
\setlength{\heavyrulewidth}{0.8pt}
\setlength{\lightrulewidth}{0.4pt}
\setlength{\cmidrulewidth}{0.4pt}

% 设置表格内文字为宋体五号字，单倍行距
\AtBeginEnvironment{tabular}{\songti\zihao{5}\linespread{1.0}\selectfont}
\AtBeginEnvironment{tabularx}{\songti\zihao{5}\linespread{1.0}\selectfont}
\AtBeginEnvironment{longtable}{\songti\zihao{5}\linespread{1.0}\selectfont}

% 设置表注格式（可选参数为注释宽度；默认与正文同宽）
% 建议：若需与表格起始位置严格对齐，可按表宽调用，如 \tablesource[11cm]{...}
\newcommand{\tablesource}[2][\linewidth]{%
  \par\vspace{4pt}%
  \noindent\hspace*{\dimexpr(\linewidth-#1)/2\relax}%
  \parbox[t]{#1}{\songti\rmfamily\zihao{-5}\linespread{1.5}\selectfont\setlength{\parindent}{0pt}\setlength{\parskip}{0pt}#2}%
}

% 设置图注格式（可选参数为注释宽度；默认与正文同宽）
\newcommand{\figsource}[2][\linewidth]{%
  \par\vspace{4pt}%
  \noindent\hspace*{\dimexpr(\linewidth-#1)/2\relax}%
  \parbox[t]{#1}{\songti\rmfamily\zihao{-5}\linespread{1.5}\selectfont\setlength{\parindent}{0pt}\setlength{\parskip}{0pt}#2}%
}


% 设置插图与正文之间的间距
\setlength{\intextsep}{\baselineskip} % 插图与正文之间上下各空一行
\setlength{\textfloatsep}{\baselineskip}


%%%%%%%%%%%%%%%%%%%%%% code style %%%%%%%%%%%%%%%%%%%%%%

\RequirePackage{listings}

\definecolor{codegreen}{rgb}{0,0.6,0}
\definecolor{codegray}{rgb}{0.5,0.5,0.5}
\definecolor{codepurple}{rgb}{0.58,0,0.82}

\lstdefinestyle{defaultstyle}{
    commentstyle=\color{codegreen},
    keywordstyle=\color{magenta},
    numberstyle=\tiny\color{codegray},
    stringstyle=\color{codepurple},
    basicstyle=\ttfamily\footnotesize,
    inputencoding=utf8,
    extendedchars=true,
    columns=fullflexible,
    showstringspaces=false,
    upquote=true,
    breaklines=true,
    keepspaces=true,
    tabsize=2,
    frame=single,
}

\lstset{style=defaultstyle}

%%%%%%%%%%%%%%%%%%%%%%原创声明 %%%%%%%%%%%%%%%%%%%%%%
%声明authorization
\newcommand{\SCAU@sigline}[1]{\underline{\makebox[#1][c]{}}}
\providecommand{\SCAUOriginalityStatementText}{}
\providecommand{\SCAUCopyrightAuthorizationText}{}
\providecommand{\SCAUSubmissionConsentText}{}
\newcommand{\SCAU@authpos}[4]{%
  \begin{textblock*}{#3}(#1,#2)%
    \noindent #4%
  \end{textblock*}%
}
\newenvironment{authorization}{
  \thispagestyle{empty} % 本页不显示页码（模板要求）
  \mbox{}%
  \SCAU@authpos{81.7mm}{26.1mm}{50mm}{{\songti\bfseries\fontsize{20.5bp}{20.5bp}\selectfont 华南农业大学}}%
  \SCAU@authpos{69.9mm}{36.2mm}{72mm}{{\songti\bfseries\fontsize{20.5bp}{20.5bp}\selectfont 学位论文原创性声明}}%

  \SCAU@authpos{37.0mm}{50.1mm}{150mm}{{\songti\fontsize{14bp}{14bp}\selectfont 本人郑重声明：所呈交的学位论文是本人在导师的指导下独立进行研}}%
  \SCAU@authpos{27.1mm}{56.5mm}{160mm}{{\songti\fontsize{14bp}{14bp}\selectfont 究所取得的研究成果。除了文中特别加以标注引用的内容外，本论文不包}}%
  \SCAU@authpos{27.1mm}{62.9mm}{160mm}{{\songti\fontsize{14bp}{14bp}\selectfont 含任何其他个人或集体已经发表或撰写的作品成果。对本文的研究做出重}}%
  \SCAU@authpos{27.1mm}{69.4mm}{160mm}{{\songti\fontsize{14bp}{14bp}\selectfont 要贡献的个人和集体，均已在文中以明确方式标明。本人完全意识到本声}}%
  \SCAU@authpos{27.1mm}{75.8mm}{80mm}{{\songti\fontsize{14bp}{14bp}\selectfont 明的法律结果由本人承担。}}%

  \SCAU@authpos{37.0mm}{86.4mm}{70mm}{{\songti\fontsize{14bp}{14bp}\selectfont 作者签名：\SCAU@sigline{35mm}}}%
  \SCAU@authpos{118.4mm}{86.4mm}{55mm}{{\songti\fontsize{14bp}{14bp}\selectfont 日期：\SCAU@sigline{28mm}}}%

  \SCAU@authpos{62.1mm}{107.1mm}{90mm}{{\songti\bfseries\fontsize{20.5bp}{20.5bp}\selectfont 学位论文版权使用授权书}}%
  \SCAU@authpos{37.0mm}{120.7mm}{150mm}{{\songti\fontsize{14bp}{14bp}\selectfont 本学位论文作者完全了解学校有关保留、使用学位论文的规定，即：}}%
  \SCAU@authpos{27.1mm}{127.2mm}{160mm}{{\songti\fontsize{14bp}{14bp}\selectfont 研究生在校攻读学位期间论文工作的知识产权单位属华南农业大学。学校}}%
  \SCAU@authpos{27.1mm}{133.6mm}{160mm}{{\songti\fontsize{14bp}{14bp}\selectfont 有权保存并向国家有关部门或机构送交论文的复印件和电子版，允许学位}}%
  \SCAU@authpos{27.1mm}{140.0mm}{160mm}{{\songti\fontsize{14bp}{14bp}\selectfont 论文被查阅或在校园网上发布并供校内师生和与学校有共享协议的单位}}%
  \SCAU@authpos{27.1mm}{146.4mm}{160mm}{{\songti\fontsize{14bp}{14bp}\selectfont 浏览（除在保密期内的涉密论文外）；学校可以公布学位论文的全部或部}}%
  \SCAU@authpos{27.1mm}{152.9mm}{160mm}{{\songti\fontsize{14bp}{14bp}\selectfont 分内容，可以允许采用影印、缩印或其它复制手段保存、汇编学位论文。}}%
  \SCAU@authpos{27.1mm}{159.3mm}{110mm}{{\songti\fontsize{14bp}{14bp}\selectfont 本人电子文档的内容和纸质论文的内容相一致。}}%
  \SCAU@authpos{37.0mm}{169.8mm}{70mm}{{\songti\fontsize{14bp}{14bp}\selectfont 作者签名：\SCAU@sigline{35mm}}}%
  \SCAU@authpos{118.4mm}{169.8mm}{55mm}{{\songti\fontsize{14bp}{14bp}\selectfont 日期：\SCAU@sigline{28mm}}}%
  \SCAU@authpos{37.0mm}{180.4mm}{70mm}{{\songti\fontsize{14bp}{14bp}\selectfont 导师签名：\SCAU@sigline{35mm}}}%
  \SCAU@authpos{118.4mm}{180.4mm}{55mm}{{\songti\fontsize{14bp}{14bp}\selectfont 日期：\SCAU@sigline{28mm}}}%

  \SCAU@authpos{69.9mm}{206.4mm}{72mm}{{\songti\bfseries\fontsize{20.5bp}{20.5bp}\selectfont 学位论文提交同意书}}%
  \SCAU@authpos{37.0mm}{220.3mm}{150mm}{{\songti\fontsize{14bp}{14bp}\selectfont 本学位论文符合国家和华南农业大学关于研究生学位论文的相关规}}%
  \SCAU@authpos{27.1mm}{226.7mm}{90mm}{{\songti\fontsize{14bp}{14bp}\selectfont 定，达到学位授予要求，同意提交。}}%
  \SCAU@authpos{37.0mm}{237.1mm}{70mm}{{\songti\fontsize{14bp}{14bp}\selectfont 导师签名：\SCAU@sigline{35mm}}}%
  \SCAU@authpos{121.0mm}{237.1mm}{55mm}{{\songti\fontsize{14bp}{14bp}\selectfont 日期：\SCAU@sigline{28mm}}}%
  \SCAU@authpos{37.0mm}{246.0mm}{80mm}{{\songti\fontsize{14bp}{14bp}\selectfont 学科带头人签名：\SCAU@sigline{29mm}}}%
  \SCAU@authpos{121.0mm}{246.0mm}{55mm}{{\songti\fontsize{14bp}{14bp}\selectfont 日期：\SCAU@sigline{28mm}}}%
  \null\clearpage
}{}


%%%%%%%%%%%%%%%%%%%%%%%%%%% 摘要与关键词%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

% 中文摘要命令
\renewenvironment{abstract} {
\clearpage \phantomsection
\begin{center}
\vspace*{-2pt}
    \zihao{4} \heiti 摘 \hspace{1.1cm} 要
\vspace{10pt}
\end{center}
\vspace*{-0.18cm}
\begin{spacing}{1.5}
\songti\rmfamily\zihao{-4}
\justifying
\setlength{\parindent}{2\ccwd}
\setlength{\parskip}{0pt}
\ignorespaces
} { \par\end{spacing}\clearpage }


\newcommand{\keywords}[1]{%
  \par
  {\setstretch{1.5}\noindent\heiti\zihao{-4}关键词：\songti\rmfamily\zihao{-4}\justifying\setlength{\parindent}{0pt}\setlength{\parskip}{0pt}#1\par}
}



\providecommand{\yourDeptEN}{College of Science}
\providecommand{\yourSchoolEN}{South China Agricultural University}
\providecommand{\yourCityEN}{Guangzhou}
\providecommand{\yourPostCodeEN}{510642}
\providecommand{\yourCountryEN}{China}

% 英文摘要环境（送审/匿名版本）：不出现作者姓名和作者单位（参照 Word 模版批注）
\newenvironment{abstractEN}[1]{%
    \clearpage
    \phantomsection
    \begin{center}
      \vspace*{2pt}
      {\rmfamily\bfseries\zihao{-3} #1\par}
    \end{center}
    \vspace{0.55em}
    \begin{spacing}{1.5}
    \rmfamily\zihao{-4}
    \justifying
    \setlength{\parindent}{0pt}
    \setlength{\parskip}{0pt}
    \noindent{\bfseries\zihao{4}Abstract: }\ignorespaces
}{%
    \par
    \end{spacing}
    \clearpage
}

% 英文关键词命令："Key words:" 四号 Times New Roman 加粗；关键词小四 Times New Roman
\newcommand{\keywordsEN}[1]{%
    \par
    \noindent{\bfseries\rmfamily\zihao{4}Key words: }\rmfamily\zihao{-4}#1\par
}

%%%%%%%%%%%%%%%%%%%%%% 章节标题样式 %%%%%%%%%%%%%%%%%%%%%%

\RequirePackage{setspace,titlesec,zhnumber,titletoc}

% 修改章节编号格式
\renewcommand{\thesection}{\arabic{section}} % 一级标题：1, 2, 3
\renewcommand{\thesubsection}{\thesection.\arabic{subsection}} % 二级标题：1.1, 1.2
\renewcommand{\thesubsubsection}{\thesubsection.\arabic{subsubsection}} % 三级标题：1.1.1, 1.1.2
\renewcommand{\theparagraph}{\thesubsubsection.\arabic{paragraph}} % 四级标题：1.1.1.1, 1.1.1.2
\numberwithin{equation}{section} % 公式按章节编号：(1.1)、(1.2)...
\numberwithin{figure}{section}   % 图按章节编号：图 1.1、图 1.2...
\numberwithin{table}{section}    % 表按章节编号：表 1.1、表 1.2...

\newcommand{\sectionbreak}{\clearpage} % 每章节清页面

% 一级标题格式：中文黑体，西文Times New Roman，小三号，左对齐，无缩进，题序与标题间空1个字距
\titleformat{\section}[block]{\zihao{-3} \heiti}
{\thesection\hspace{0.5em}}{0pt}{}
\titlespacing*{\section}{0pt}{0pt}{0.2\baselineskip}

% 二级标题格式：中文黑体，西文Times New Roman，四号，左对齐，无缩进，题序与标题间空1个字距
\titleformat{\subsection}{\zihao{4} \heiti}
{\thesubsection\hspace{0.5em}}{0pt}{}
\titlespacing*{\subsection}{0pt}{0.2\baselineskip}{0.1\baselineskip}

% 三级标题格式：中文黑体，西文Times New Roman，小四号，左对齐，无缩进，题序与标题间空1个字距
\titleformat{\subsubsection}{\zihao{-4} \heiti}
{\thesubsubsection\hspace{0.5em}}{0pt}{}
\titlespacing*{\subsubsection}{0pt}{0.2\baselineskip}{0.1\baselineskip}

% 四级标题格式：中文楷体，西文Times New Roman，小四号，左对齐，无缩进，题序与标题间空1个字距
\titleformat{\paragraph}[block]{\zihao{-4} \kaishu} % 使用 [block] 模式
{\theparagraph\hspace{1\ccwd}}{0pt}{} % 题序后空1个字距
\titlespacing*{\paragraph}{0pt}{0pt}{0pt} % 左缩进0pt，段前0pt，段后0pt

\setcounter{secnumdepth}{3} % 正文编号到三级标题（1 / 1.1 / 1.1.1）




%%%%%%%%%%%%%%%%%%%%%% 目录样式 %%%%%%%%%%%%%%%%%%%%%%
% 定义目录标题格式
\renewcommand\contentsname{%
  \vspace*{-1.18cm}
  \makebox[\textwidth][c]{\heiti \zihao{-3} 目\hspace{0.78cm}录}
  \vspace{2pt}
}

\newcommand{\SCAU@tocleader}{\titlerule*[0.22pc]{.}}

\titlecontents{section}[0pt]{\songti \zihao{-4}\linespread{1.72}\selectfont}
{\contentslabel{1.20em}}{}%
{\SCAU@tocleader\contentspage}

\titlecontents{subsection}[1.05em]{\songti \zihao{-4}\linespread{1.72}\selectfont}
{\contentslabel{2.05em}}{}%
{\SCAU@tocleader\contentspage}

\titlecontents{subsubsection}[2.10em]{\songti \zihao{-4}\linespread{1.72}\selectfont}
{\contentslabel{2.95em}}{}%
{\SCAU@tocleader\contentspage}

% 四级标题目录格式（不在目录中显示）
% \titlecontents{paragraph}[3\ccwd]{\songti \zihao{-4}}
% {\thecontentslabel~~}{} % 四级标题编号与标题之间无空格
% {\titlerule*[0.7em]{.}\contentspage}
\setcounter{tocdepth}{3} % 设置目录深度为 3（只显示到三级标题）
\titlecontents{paragraph}[3\ccwd]{}{}{}{}


%%%%%%%%%%%%%%%%%%%%%% 命令封装 %%%%%%%%%%%%%%%%%%%%%%

% 定义参考文献环境：段前段后0行
\newenvironment{references}{
    \phantomsection
    \addcontentsline{toc}{section}{参考文献} % 添加到目录，字与字之间不空格
    \vspace*{-0.5cm}
    \setstretch{1.5}
}{
    \clearpage
}

\fancypagestyle{CUCThesisMain}{
    \fancyhf{}
    \cfoot{\songti\zihao{5}{\thepage}}  % 明确设置页码为五号字
    \renewcommand{\headrulewidth}{0pt}  % 页眉无装饰线
    \renewcommand{\footrulewidth}{0pt}  % 页脚无装饰线，页码两侧无修饰
}

% Front matter page numbering (Roman): call this AFTER cover & statements.
\newcommand{\frontmatter}{%
  \clearpage
  \pagestyle{CUCThesisMain}%
  \pagenumbering{Roman}%
  \setcounter{page}{1}%
}


\newcommand{\contentpage}{
  \vspace*{-12pt}
  \begin{spacing}{1.5}
    \tableofcontents
  \end{spacing}

  \clearpage


  \pagenumbering{arabic}
  \setcounter{page}{1}
}

\newcommand{\nonumsection}[1]{
  \phantomsection
  \section*{#1}
  \addcontentsline{toc}{section}{#1}
}

\newcommand{\abbrevitem}[3]{#1 & #2 & #3\\}

\newenvironment{abbreviation}{
  \clearpage
  \phantomsection
  \mbox{}%
  \SCAU@authpos{54.0mm}{19.4mm}{100mm}{{\centering\heiti\zihao{-3} 英文缩略词（符号表）\par}}%
  \SCAU@authpos{27.0mm}{28.9mm}{162mm}{\rule{\linewidth}{0.5pt}}%
  \SCAU@authpos{27.5mm}{33.2mm}{18mm}{{\songti\zihao{-4} 英文缩写}}%
  \SCAU@authpos{34.9mm}{33.2mm}{36mm}{{\songti\zihao{-4} 英文全称}}%
  \SCAU@authpos{87.8mm}{33.2mm}{28mm}{{\songti\zihao{-4} 中文全称}}%
  \SCAU@authpos{27.0mm}{38.1mm}{162mm}{\rule{\linewidth}{0.5pt}}%
  \begin{textblock*}{162mm}(27.0mm,41.8mm)
    \songti\zihao{-4}\setstretch{1.5}\setlength{\tabcolsep}{0pt}\renewcommand{\arraystretch}{1.7}%
    \begin{tabular*}{162mm}{@{}p{2.05cm}@{\hspace{1.15cm}}p{7.2cm}@{\hspace{1.3cm}}p{2.6cm}@{}}
}{
      \end{tabular*}
  \end{textblock*}
  \SCAU@authpos{27.0mm}{76.0mm}{162mm}{\rule{\linewidth}{0.5pt}}%
  \clearpage
}





%%%%%%%%%%%%%%%%%%%%%% 封面 %%%%%%%%%%%%%%%%%%%%%%
\providecommand{\thesisTitle}{}
\providecommand{\yourDept}{}
\providecommand{\schoolCode}{10564}
\providecommand{\classNumber}{}
\providecommand{\securityLevel}{}
\providecommand{\degreeTitleCN}{硕\hspace{1.4\ccwd}士\hspace{1.4\ccwd}学\hspace{1.4\ccwd}位\hspace{1.4\ccwd}论\hspace{1.4\ccwd}文}
\providecommand{\firstAdvisor}{\yourMentor}
\providecommand{\secondAdvisor}{}
\providecommand{\yourMajor}{}
\providecommand{\thesisTypeCN}{专业学位类别}
\providecommand{\fieldName}{无}
\providecommand{\researchDirection}{}
\providecommand{\thesisNumber}{}
\providecommand{\committeeChair}{}
\providecommand{\thesisPlaceCN}{中国·广州}
% NOTE: 学位授予年月上半年通常为 6 月，下半年为 12 月（以学院要求为准）。
\providecommand{\thesisDateCN}{\number\year 年 \number\month 月}

\newcommand{\dunderline}[3][-5.4pt]{{
  \setbox0=\hbox{#3}
  % 将内容 #3 放入一个盒子中
  \ooalign{\copy0\cr\rule[\dimexpr#1-#2\relax]{\wd0}{#2}}
  % 使用 `\ooalign` 在内容下方绘制一条线：
  % `\copy0` 复制盒子中的内容
  % `\rule` 绘制一条水平线，线的位置由 `#1` 和 `#2` 控制，宽度为盒子的宽度
}}
% 定义一个名为 `dunderline` 的命令，用于在文本下方添加下划线
% 参数：
% `#1` 可选参数，默认值为 -6pt，控制下划线的垂直位置
% `#2` 必选参数，控制下划线的粗细
% `#3` 必选参数，需要添加下划线的文本

\newcommand{\infobox}[2]{
    \hspace{2.4cm}\heiti\zihao{-2}\textbf{\selectfont{#1~\dunderline{0.5pt}{\makebox[8cm][c]{#2}}}}
}
% 定义一个名为 `infobox` 的命令，用于生成带下划线的信息框
% 参数：
% `#1` 信息框的标签（如“学院”、“专业”等）
% `#2` 信息框的内容
% 格式：
% `\hspace{2.4cm}` 左侧缩进 2.4cm
% `\heiti\zihao{-2}\textbf` 设置字体为黑体小二加粗
% `\dunderline{1pt}{\makebox[8cm][c]{#2}}` 在内容下方添加 1pt 的下划线，并将内容居中放在 8cm 的盒子中

\newcommand{\trbox}[2]{
\hspace{2.4cm}\heiti\zihao{-2}\textbf{\selectfont{#1~\dunderline{0.5pt}{\makebox[3.2cm][c]{#2}}}}
}
\newcommand{\jobbox}[2]{
\hspace{2.4cm}\heiti\zihao{-2}\textbf{\selectfont{#1~\dunderline{0.5pt}{\makebox[3.0cm][c]{#2}}}}
}
\newcommand{\datebox}[2]{
\hspace{2.4cm}\heiti\zihao{-2}\textbf{\selectfont{#1~\makebox[8cm][l]{#2}}}
}

\newcommand{\SCAU@ulinebox}[2]{%
  \underline{\makebox[#1][l]{\strut #2}}%
}

\newlength{\SCAUCoverLabelWidth}
\newlength{\SCAUCoverColonWidth}
\setlength{\SCAUCoverLabelWidth}{4.10cm}
\setlength{\SCAUCoverColonWidth}{0.56cm}
\newcommand{\SCAUCoverField}[2]{%
  \noindent\hspace*{3.0cm}%
  \makebox[\SCAUCoverLabelWidth][l]{#1}%
  \makebox[\SCAUCoverColonWidth][c]{：}#2\par
}

\newcommand{\coverpage}{%
  \begin{titlepage}
    \thispagestyle{empty}
    % 参考 PDF 封面坐标（pt，从页面左上角计）：
    %   校徽图片 top=121.3   硕士学位论文 top=192.6   论文题目 top=322.8
    %   学院名称 top=429.1   中国·广州 top=711.8    日期 top=736.7
    %   信息字段行间距 ≈45.3pt
    %
    \begin{center}
      % ---- 校徽+校名图片 ---- ref top=121.3pt
      \vspace*{1.39cm}%
      \includegraphics[width=11.43cm]{SCAU1.png}%
      \par\nointerlineskip
      % ---- 硕 士 学 位 论 文 ----
      % 为实现与参考 PDF 像素级一致，直接使用从参考首页裁出的标题图
      \vspace{0.40cm}%
      \includegraphics[width=13.64cm]{cover-title-ref.png}\par%
      \nointerlineskip
      % ---- 论文题目 ---- ref top=322.8pt
      % 黑体，二号字(22bp)，居中
      \vspace{3.09cm}%
      {\heiti\fontsize{22bp}{22bp}\selectfont \thesisTitle\par}%
    \end{center}
    \nointerlineskip

    % ---- 信息字段区 ---- ref top=429.1pt
    % 宋体，三号字(16bp)
    \vspace{2.67cm}%

    % 行间距：参考 PDF 实测 ≈45.3pt
    % 全局 \linespread{1.5} 会把 baselineskip ×1.5
    % 因此设 nominal baselineskip = 45.3/1.5 = 30.2bp
    % 标签框宽 4.66cm：保证内容起始 x≈293pt（与参考 PDF 对齐）
    {\songti\fontsize{16bp}{30.2bp}\selectfont
      \setlength{\parindent}{0pt}
      \setlength{\parskip}{0pt}
      \SCAUCoverField{学\hspace{0.64\ccwd}院\hspace{0.64\ccwd}名\hspace{0.64\ccwd}称\hspace{0.64\ccwd}}{\yourDept}
      \ifSCAU@professional
        \SCAUCoverField{专业学位类别}{\thesisTypeCN}
        \SCAUCoverField{领\hspace{3.95\ccwd}域}{\fieldName}
      \else
        \SCAUCoverField{专\hspace{0.64\ccwd}业\hspace{0.64\ccwd}名\hspace{0.64\ccwd}称\hspace{0.64\ccwd}}{\yourMajor}
      \fi
      \SCAUCoverField{研\hspace{0.64\ccwd}究\hspace{0.64\ccwd}方\hspace{0.64\ccwd}向\hspace{0.64\ccwd}}{\researchDirection}
      \SCAUCoverField{论\hspace{0.64\ccwd}文\hspace{0.64\ccwd}编\hspace{0.64\ccwd}号\hspace{0.64\ccwd}}{\thesisNumber}
    }

    \vfill

    % 中国·广州 / 日期：宋体三号(16bp)，居中
    % ref: 中国·广州 top=711.8, 日期 top=736.7, 间距≈24.9pt
    % nominal baselineskip = 24.9/1.5 ≈ 15.8bp（补偿行间距偏差）
    \begin{center}
      {\songti\fontsize{16bp}{15.8bp}\selectfont
        \thesisPlaceCN\par
        \thesisDateCN\par
      }
    \end{center}
    \vspace{0.38cm}%
  \end{titlepage}
}
% 定义一个名为 `coverpage` 的命令，用于生成论文封面


%%%%%%%%%%%%%%%%%%%%%% 编程语言语法高亮支持 %%%%%%%%%%%%%%%%%%%%%%

\usepackage{color}
\definecolor{lightgray}{rgb}{.9,.9,.9}
\definecolor{darkgray}{rgb}{.4,.4,.4}
\definecolor{purple}{rgb}{0.65, 0.12, 0.82}
\definecolor{orange}{rgb}{0.9, 0.4, 0.0}

% ====================== JavaScript ======================
\lstdefinelanguage{JavaScript}{
  keywords={typeof, new, true, false, catch, function, return, null, switch, var, if, in, while, do, else, case, break, const},
  keywordstyle=\color{blue}\bfseries,
  ndkeywords={class, export, boolean, throw, implements, import, this, async},
  ndkeywordstyle=\color{darkgray}\bfseries,
  identifierstyle=\color{black},
  sensitive=false,
  comment=[l]{//},
  morecomment=[s]{/*}{*/},
  commentstyle=\color{purple}\ttfamily,
  stringstyle=\color{red}\ttfamily,
  morestring=[b]',
  morestring=[b]"
}

% ====================== Python ======================
\lstdefinelanguage{Python}{
  keywords={and, as, assert, break, class, continue, def, del, elif, else, except, False, finally, for, from, global, if, import, in, is, lambda, None, nonlocal, not, or, pass, raise, return, True, try, while, with, yield},
  keywordstyle=\color{blue}\bfseries,
  ndkeywords={self, print, range, len, input, int, str, list, dict, set, tuple},
  ndkeywordstyle=\color{orange}\bfseries,
  identifierstyle=\color{black},
  sensitive=true,
  comment=[l]{\#},
  commentstyle=\color{purple}\ttfamily,
  stringstyle=\color{red}\ttfamily,
  morestring=[b]",
  morestring=[b]'
}

% ====================== C ======================
\lstdefinelanguage{C}{
  keywords={auto, break, case, char, const, continue, default, do, double, else, enum, extern, float, for, goto, if, inline, int, long, register, restrict, return, short, signed, sizeof, static, struct, switch, typedef, union, unsigned, void, volatile, while, _Alignas, _Alignof, _Atomic, _Bool, _Complex, _Generic, _Imaginary, _Noreturn, _Static_assert, _Thread_local},
  keywordstyle=\color{blue}\bfseries,
  ndkeywords={printf, scanf, main, include, define, malloc, free, NULL},
  ndkeywordstyle=\color{darkgray}\bfseries,
  identifierstyle=\color{black},
  sensitive=true,
  comment=[l]{//},
  morecomment=[s]{/*}{*/},
  commentstyle=\color{purple}\ttfamily,
  stringstyle=\color{red}\ttfamily,
  morestring=[b]",
  morestring=[b]'
}

% ====================== C++ ======================
\lstdefinelanguage{C++}{
  keywords={alignas, alignof, and, and_eq, asm, atomic_cancel, atomic_commit, atomic_noexcept, auto, bitand, bitor, bool, break, case, catch, char, char8_t, char16_t, char32_t, class, co_await, co_return, co_yield, complex, const, const_cast, constexpr, consteval, consexpr, continue, decltype, default, delete, do, double, dynamic_cast, else, enum, explicit, export, extern, false, float, for, friend, goto, if, import, inline, int, long, module, mutable, namespace, new, noexcept, not, not_eq, nullptr, operator, or, or_eq, private, protected, public, ref, register, reinterpret_cast, requires, return, short, signed, sizeof, static, static_assert, static_cast, struct, switch, synchronized, template, this, thread_local, throw, true, try, typeid, typename, union, unsigned, using, virtual, void, volatile, wchar_t, while, xor, xor_eq},
  keywordstyle=\color{blue}\bfseries,
  ndkeywords={std, string, vector, map, cout, cin, endl, namespace, include, define},
  ndkeywordstyle=\color{orange}\bfseries,
  identifierstyle=\color{black},
  sensitive=true,
  comment=[l]{//},
  morecomment=[s]{/*}{*/},
  commentstyle=\color{purple}\ttfamily,
  stringstyle=\color{red}\ttfamily,
  morestring=[b]",
  morestring=[b]'
}

%%%%%%%%%%%%%%%%%%%%%%%%%%%% 附录设定 %%%%%%%%%%%%%%%%%%%%%%%%%%%%
% 参考 Word 模版（ref-18/ref-19）：
% - 目录仅出现一次“附录”条目（不列出每个附录 A/B...）
% - 附录标题显示为“附录A：标题”（A/B 为字母），并与正文一级标题同风格（左对齐）
\newif\ifSCAU@inappendix
\newif\ifSCAU@appendixfirst
\SCAU@inappendixfalse
\SCAU@appendixfirstfalse

% Enter appendix mode: call this once, then use \appendixsection{...}
\renewcommand{\appendix}{%
  \SCAU@inappendixtrue
  \SCAU@appendixfirsttrue
  \setcounter{section}{0}%
  \setcounter{subsection}{0}%
  \setcounter{subsubsection}{0}%
  % 让附录编号为 A, B...，从而图/表/公式可自然得到 A.1、A.2...
  \renewcommand{\thesection}{\Alph{section}}%
  \renewcommand{\theHsection}{appendix.\Alph{section}}%
}

% Create one appendix (A/B/...) page heading.
% Note: It intentionally does NOT add a ToC entry (ToC only has "附录").
\newcommand{\appendixsection}[1]{%
  \clearpage
  \phantomsection
  \ifSCAU@appendixfirst
    \addcontentsline{toc}{section}{附录}%
    \SCAU@appendixfirstfalse
  \fi
  \refstepcounter{section}%
  \pdfbookmark[1]{附录\thesection}{appendix.\thesection}%
  {\noindent\heiti\zihao{-3}%
    \if\relax\detokenize{#1}\relax
      % 无标题时，保留中文与字母间的自然间距（ref-19）
      附录\thesection%
    \else
      % 有标题时，去掉“中文 + 拉丁字母”之间自动空隙，贴近 Word 模版“附录A：...”观感（ref-18）
      {\xeCJKsetup{CJKecglue=\hskip 0pt}附录\thesection}：#1%
    \fi
    \par}%
  \vspace{0.8\baselineskip}%
}

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%致谢%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

% 定义致谢内容格式
\newenvironment{acknowledgement}{%
  \clearpage\addcontentsline{toc}{section}{致谢} % 目录中"致谢"不空格
  \section*{\makebox[6\ccwd][c]{致\hspace{4\ccwd}谢}} % 添加致谢标题（强制4个汉字宽度）
  \vspace{1em}
  \setlength{\parindent}{2\ccwd} % 首行缩进2字距（2 个中文字符）
  \setstretch{1.5} % 1.5倍行距
  \zihao{-4} % 小四号
  \setstretch{1.5} % 1.5倍行距
  \setlength{\parskip}{0pt} % 段前段后不额外加空行


}{%
  \par    
}


%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%脚注%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
\RequirePackage{ragged2e}
% 设置脚注格式
\RequirePackage[perpage]{footmisc}
% 注释序号：①②③…（每页单独排序），与 Word 模版一致（ref-07）
\newcommand{\SCAU@circledfont}{\relax}
% 优先使用带圈数字覆盖较全的符号字体；不存在则退回到宋体（Windows 常见）。
\IfFontExistsTF{Segoe UI Symbol}{%
  \renewcommand{\SCAU@circledfont}{\fontspec{Segoe UI Symbol}}%
}{%
  \IfFontExistsTF{SimSun}{%
    \renewcommand{\SCAU@circledfont}{\fontspec{SimSun}}%
  }{}%
}
\newcommand{\SCAU@circlednum}[1]{%
  {\SCAU@circledfont
    \ifcase#1\relax
    \or ①\or ②\or ③\or ④\or ⑤\or ⑥\or ⑦\or ⑧\or ⑨\or ⑩%
    \or ⑪\or ⑫\or ⑬\or ⑭\or ⑮\or ⑯\or ⑰\or ⑱\or ⑲\or ⑳%
    \else #1\fi
  }%
}
\renewcommand{\thefootnote}{\SCAU@circlednum{\arabic{footnote}}}
% Word 模版脚注分隔线为短横线（ref-07）
\renewcommand{\footnoterule}{%
  \kern -3pt
  \hrule width .4\columnwidth
  \kern 2.6pt
}
\renewcommand{\footnotelayout}{%
  \songti\zihao{5} % 注释用五号字
  \setstretch{1.0} % 单倍行距
  \setlength{\parindent}{0pt} % 无缩进
  \setlength{\parskip}{0pt} % 段前0行，段后0行
  \justifying % 两端对齐
}

% `footmisc` 的 `perpage` 选项已启用注释按页编号
\makeatletter
% 脚注正文处的序号不使用上标，尽量贴近 Word 模版观感（ref-07）
\renewcommand{\@makefntext}[1]{%
  \noindent
  \hangindent=1.8em%
  \hangafter=1%
  \hb@xt@1.8em{\hss\thefootnote\ }#1%
}
\makeatother
