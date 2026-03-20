scriptencoding utf-8
" vim: set shiftwidth=2 tabstop=2 softtabstop=2 ft=vim fdm=marker

let mapleader								="\<Space>"	"	MUST BE SET BEFORE ANY LEADER MAPPINGS ARE DEFINED
let maplocalleader					=',' 				" tho I pretty much just hardcode to , for 

"{{{ 				PLUGIN LOAD
if !exists('g:vscode')
filetype off

let data_dir = has('nvim') ? stdpath('data') . '/site' : '~/.vim'
if empty(glob(data_dir . '/autoload/plug.vim'))
  silent execute '!curl -fLo '.data_dir.'/autoload/plug.vim --create-dirs  https://raw.githubusercontent.com/junegunn/vim-plug/master/plug.vim'
  autocmd VimEnter * PlugInstall --sync | source $MYVIMRC
endif
"lua << EOF
"local data_dir = vim.fn.stdpath('data')
"if vim.fn.empty(vim.fn.glob(data_dir .. '/site/autoload/plug.vim')) == 1 then
"  vim.cmd('silent !curl -fLo ' .. data_dir .. '/site/autoload/plug.vim --create-dirs https://raw.githubusercontent.com/junegunn/vim-plug/master/plug.vim')
"  vim.o.runtimepath = vim.o.runtimepath
"  vim.cmd('autocmd VimEnter * PlugInstall --sync | source $MYVIMRC')
"end
"EOF
" let g:plug_home      =stdpath('data') . '/plugged' 	"nvim uses stdpath('data') for plugin storage by default
" if empty(glob(g:plug_home)) "{{{2  INSTALL VIM-PLUG IF NEEDED
"   silent !curl -fLo ~/.vim/autoload/plug.vim --create-dirs https://raw.githubusercontent.com/junegunn/vim-plug/master/plug.vim
"   autocmd VimEnter * PlugInstall --sync | source $MYVIMRC
" endif
call plug#begin()
"}}}

"{{{2					 --- FUZZ ME 'ARD | WIT UR <BAR>-LINE 	  					PLUG
" Plug 'ctrlpvim/ctrlp.vim' "| Plug 'tacahiroy/ctrlp-funky' | Plug 'sgur/ctrlp-extensions.vim' | Plug 'jasoncodes/ctrlp-modified.vim'
" Plug 'nixprime/cpsm', {'do': 'set -x PY3 ON; ./install.sh'}        "matcher for ctrlp/deoplete
Plug 'junegunn/fzf', { 'do': 'yes \| ./install' } | Plug 'junegunn/fzf.vim' "proper way when already have brew fzf. should check if path exists first tho, for linuxbrew etc
" Plug 'liuchengxu/vim-clap', { 'do': { -> clap#installer#force_download() } }
Plug 'voldikss/vim-floaterm'
" Plug 'teto/nvim-palette', { 'do': ':UpdateRemotePlugins'}   "no working dunno what it is anyways. opts fuzzy. needs: python -mpip install --user pandas
" Plug 'francoiscabrol/ranger.vim' | Plug 'rbgrouleff/bclose.vim' "HOW FUCKING IRONIC A PLUG NAMED 'bclose' WOULD WIPE ALL MY BUFFERS AND FUCK ME.... ranger integration, plus neovim dependency
" Plug 'kevinhwang91/rnvimr', {'do': 'make sync'}             "ranger integration. new modern hopefully not dangerous

if !exists('g:pager_mode_so_chill_w_fatasses')  "go pc
Plug 'vim-airline/vim-airline' "| Plug 'vim-airline/vim-airline-themes'
Plug 'mhinz/vim-startify'  									"nice lil start page/session manager
" Plug 'tpope/vim-obsession' | Plug 'dhruvasagar/vim-prosession' "obsession-based manager of joint session manitee to the chair(s) of people's mutual amateur persistance(leninist-revolutionary) pro forma and Bono
Plug 'mbbill/undotree' ", {'on': 'UndotreeToggle'}
" Plug 'majutsushi/tagbar' ", {'on': 'TagbarToggle'}    eh...
Plug 'preservim/nerdtree'      " Plug 'Xuyuanp/nerdtree-git-plugin'	 on-again off-again slowdown issues ugh
Plug 'Xuyuanp/nerdtree-git-plugin'

Plug 'ryanoasis/vim-devicons' 							"post-emoji bullshit for adult idiots. so fucking pretty
Plug 'tiagofumo/vim-nerdtree-syntax-highlight'
Plug 'kyazdani42/nvim-web-devicons'
endif

" Plug 'nvim-telescope/telescope.nvim'
" Plug 'nvim-telescope/telescope-fzf-native.nvim', { 'do': 'make' }

"Plug 'padde/jump.vim'												"autojump in vim
Plug 'gcmt/taboo.vim' 											"rename tabs and stuff
" Plug 'bling/vim-bufferline'                 "buffer list in cmd bar? sounds nifty, mostly just random spew there anyways. But ugly and too aggro. Fork and fix?
"{{{2					 --- SYNTAX B REAL COLERFULL												PLUG
" Plug 'sheerun/vim-polyglot' 								"shit ton of different languages
let g:polyglot_disabled=['tmux', 'json', 'python', 'clojure', 'fish'] "have better replacements
"{{{ HONEST HARDWORKING MURICAN SYNTAXES OUT OF A JOB BC POLYGLOT IMGRANTS???
Plug 'xolox/vim-misc', {'for': 'lua'} | Plug 'xolox/vim-lua-ftplugin', {'for': 'lua'} "| Plug 'xolox/vim-lua-inspect'
Plug 'darfink/vim-plist' ", 		{'for': 'plist'} vimplug doesnt recognize plist files
"}}}
Plug 'wilriker/vim-fish',    		{'for': 'fish'} "more active than 'dag/vim-fish' and kballard fork
Plug 'tmux-plugins/vim-tmux' 								"polyglot has a bullshit one
Plug 'jez/vim-github-hub'                   "github ft
" Plug 'MikeCoder/markdown-preview.vim'
Plug 'elzr/vim-json'												"proper json hl
" Plug 'hail2u/vim-css3-syntax'
" Plug 'shmargum/vim-sass-colors'             "buggy piece of shit
Plug 'cakebaker/scss-syntax.vim'
Plug 'tikhomirov/vim-glsl'
Plug 'jceb/vim-orgmode' | Plug 'tpope/vim-speeddating'  "orgmode a la emacs + date incr/decr support plug so it'll stop complaining...
" Plug 'junegunn/goyo.vim' | Plug 'junegunn/limelight.vim'  "for writing normal text or some shit
" Plug 'reedes/vim-pencil' 										"natural text processing
Plug 'hdima/python-syntax' 									"better python syntax def
Plug 'octol/vim-cpp-enhanced-highlight'     "modern c++
" Plug 'gauteh/vim-cppman'                    "cppman K integration... does the nomodifiable bug dance + fucks w word settings
Plug 'skywind3000/vim-cppman'                 "is this fucking stuff??
" Plug 'lervag/vimtex', {'for': 'tex'}
" Plug 'xuhdev/vim-latex-live-preview', { 'for': 'tex' }
" Plug 'oranget/vim-csharp'


" LANG UTILS
" Plug 'metakirby5/codi.vim'                  "real-time double-pane REPL
" Plug 'bfredl/nvim-ipy'											"ipython integration
" Plug 'Vigemus/iron.nvim',  {'branch': 'legacy'}                   "more python/repl stuff
" Plug 'klen/python-mode', 				        {'for': 'python'}

Plug 'Shougo/vinarise.vim', 			{'on': 'Vinarise'}	"hex viewer
" Plug 'powerman/vim-plugin-AnsiEsc' 					"view files with ansi escape colors.
" Plug 'RRethy/vim-hexokinase', {'do': 'make hexokinase', 'for': ['vim', 'css', 'html', 'js', 'cljs', 'conf']}      "colorizer but modarn2000 MUCH faster
Plug 'RRethy/vim-hexokinase', {'do': 'make hexokinase'}      "colorizer but modarn2000 MUCH faster
"else can run manual ya. or extend. but everything is stupid.
"~/.vim/plugged/vim-hexokinase/autoload/hexokinase/patterns try tweaking default colors so normal then pr... is bad
"
" Plug 'tweekmonster/nvim-api-viewer'
" Plug 'mhinz/vim-galore'													"not actually a plug, but bunch of good vim infoz
" Plug 'mhinz/vim-halo'														"helper thing sorta to blink current line on timer. incorporate into meta etc...

" Plug 'bps/vim-tshark'
" Plug 'diepm/vim-rest-console'
" Plug 'mattn/webapi-vim'
" Plug 'carlosrocha/vim-chrome-devtools', { 'do': 'npm install && npm run build' }
Plug 'othree/yajs.vim',						{'for': 'javascript'} | Plug 'othree/es.next.syntax.vim', {'for': 'javascript'} "better javascript syntax inkl ES6+ES7
" Plug 'delphinus/vim-firestore'
" Plug 'github/copilot.vim'                      "copilot for vim
" Plug 'zbirenbaum/copilot.lua'

" Plug 'martong/vim-compiledb-path'
" Plug '~/CODE/VIM/FORKS--/vim-compiledb-path'
" Plug 'jeaye/color_coded'										"fancy clang highlighting...no neovim support yet :/
" Plug 'arakashic/chromatica.nvim'						"same but for nvim. p buggy, hl-wise
" Plug 'scrooloose/vim-slumlord' | Plug 'aklt/plantuml-syntax'  "uml for stupid uni
" Plug 'SirVer/ultisnips'

"Plug 'sophacles/vim-processing'

"{{{3  						CLOSE UR CORNER
Plug 'tpope/vim-fireplace' 			            "try rm for clojure because keeps dropping and having to reload files ugh
" Plug 'clojure-vim/acid.nvim',		{'for': 'clojure', 'do': 'UpdateRemotePlugins'}				"seems buggy. general clojure plug somehow...
" Plug 'liquidz/vim-iced',          {'for': 'clojure'}
" Plug 'Olical/conjure',            {'for': 'clojure'}
" Plug 'markwoodhall/vim-aurepl'
Plug 'clojure-vim/vim-cider',     {'for': 'clojure'} "more refactor/cider...
" Plug 'arsenerei/vim-sayid'
" Plug 'SevereOverfl0w/vim-replant', { 'do': ':UpdateRemotePlugins' }
" Plug 'dgrnbrg/vim-redl'
" Plug 'clojure-vim/async-clj-highlight', {'for': 'clojure'}		"hl local, referred, aliased vars as guns/vim-clojure-highlight, but async for nvim
" then fork and put as different eg clojureUserFunc clojureUserVar etc....
Plug 'venantius/vim-eastwood', 		{'for': 'clojure'}
Plug 'humorless/vim-kibit', 		  {'for': 'clojure'}
Plug 'venantius/vim-cljfmt', 			{'for': 'clojure'}				"clojure formatter
Plug 'guns/vim-clojure-static' 					                    "clojure hl, format, etc
" Plug 'clojure-vim/clj-refactor.nvim',	{'for': 'clojure'}		"refactor-nrepl frontend
Plug 'tpope/vim-classpath', 			{'for':['clojure', 'java']}
Plug 'tpope/vim-salve', 	        {'for': 'clojure'}	"auto clojure/java classpath. could be this fucking me?
Plug 'guns/vim-sexp', {'for': ['clojure', 'fennel']} "| Plug 'tpope/vim-sexp-mappings-for-regular-people', {'for': 'clojure'}
" Plug 'kotarak/vimpire', {'for': 'clojure'}    "prepl-based ide functionality. maybe worth using one day...
" Plug 'junegunn/rainbow_parentheses.vim' ", {'on': 'RainbowParentheses'} "active fork of kien/rainbow_parentheses.vim
Plug 'bfontaine/zprint.vim',      {'for': 'clojure'}
"}}}

" Plug 'mattn/emmet-vim',         {'for': 'html'}  "web snippet expansion stuff html zencoding

" Plug 'jaxbot/selective-undo.vim'            "hacky line undo thing. hijacks mappings anyways check inside maybe. would be nice to have somethnig between undo and undo hunk?

" Plug 'joonty/vdebug'											"adds itself to path again and again it seems
" Plug 'ncm2/float-preview.nvim'              "not ncm plug, general thing. doesnt support hl and cocs is better so

Plug 'mfussenegger/nvim-dap'
Plug 'mfussenegger/nvim-dap-python'
Plug 'Pocco81/DAPInstall.nvim'

"{{{3  						COMPLETE COMPLETE SOURCES
Plug 'clojure-vim/async-clj-omni'

" Plug 'wellle/tmux-complete.vim'
" Plug 'thalesmello/webcomplete.vim'

"}}}

" Plug 'powerman/vim-plugin-viewdoc'          "some extra man/doc support. but actually sucks cause fucks with settings.
" Plug 'Shougo/echodoc.vim' 							"show function args in msg area after completing function name
" Plug 'neomake/neomake'

" Plug 'chrisbra/unicode.vim'							"unicode char completion

"{{{2  				 --- UTILNTTY																		PLUG
" Plug 'Khouba/indent-detector.vim'             "always pissing me off
Plug 'tomtom/tcomment_vim', {'on': 'TComment'} 	"toggle comments better. fix mappings in commentary so can nuke...
Plug 'tpope/vim-commentary' 	                  "toggle comments with textobjs
" Plug 'tpope/vim-surround' 											"put stuff around stuff
Plug 'tpope/vim-repeat' 												" . for plugins
Plug 'tpope/vim-abolish'                         "s -> S
" Plug 'kana/vim-arpeggio'												"key chord support
" Plug 'jiangmiao/auto-pairs' 										"test if works better than gentle ver
" Plug 'Shougo/neopairs.vim'      				"autopairs from shuogo?
Plug 'bfredl/nvim-miniyank' 										"pro yank killring like in shell
Plug 'machakann/vim-highlightedyank'						"should be part of default vim
" Plug 'vim-scripts/highlight.vim' 								"bare fucks shit up. Find alternative 	 hl shit without :hi. toggle mark-highlight current line etc
" Plug 't9md/vim-textmanip' 											"move lines around visually
" Plug 'salsifis/vim-transpose'                   "transpose words n shit
Plug 'AndrewRadev/splitjoin.vim'								"break up single-line statements into multi-line ones, and vice versa
Plug 'tommcdo/vim-exchange' 										"easily flip two words/motions
Plug 'terryma/vim-expand-region' 								"select awesomely
" Plug 'tomtom/tinykeymap_vim' 										"for repeating multikey stuff easier (eg. C-w-+)
" Plug 'tpope/vim-rsi' 														"readline bindings
Plug 'vim-utils/vim-husk' 											"less aggro readline bindings?
Plug 'junegunn/vim-easy-align' 									"easier more better text align than tabular
" Plug 'ntpeters/vim-better-whitespace'           "only nazis like white spaces
" Plug '907th/vim-auto-save', {'for': 'text'} 		"autosave, for my note popup term
" Plug 'MarcWeber/vim-addon-local-vimrc', {'for': 'text'} 	"per folder .localvimrc
" Plug 'tpope/vim-bone' 													"tmux stuff
" Plug 'benmills/vimux'  | Plug 'julienr/vimux-pyutils'   "fucking with my mappings, piss off
Plug 'tpope/vim-eunuch' 		 										"shell tool unix stuff
"Plug 'lambdalisue/suda.vim'                     "nvim sudo edit. requires both pw + touchid heh
" Plug 'justinmk/vim-dirvish'											"aardKORE rename...dir viewer heuh
" Plug 'tpope/vim-dispatch', {'on': 'Dispatch'} | Plug 'radenling/vim-dispatch-neovim' 	"async shell jobs etc
Plug 'tpope/vim-scriptease' 										"do debug a scriptz (+ :Verbose = auto redir to preview window, hell yeah)
Plug 'kana/vim-textobj-user' | Plug 'kana/vim-textobj-line'	 | Plug 'kana/vim-textobj-indent'								"custom text objects
Plug 'thinca/vim-textobj-between' | Plug 'saaguero/vim-textobj-pastedtext'
Plug 'jceb/vim-textobj-uri' | Plug 'kana/vim-textobj-syntax' | Plug 'rhysd/vim-textobj-continuous-line'
Plug 'thalesmello/vim-textobj-methodcall' "| Plug 'kana/vim-textobj-function'
" Plug 'vimtaku/vim-textobj-keyvalue' | Plug 'kana/vim-textobj-entire'	"both these much heavier during startup than other plugs. only 30ms, but since I don't really use them anyways...
" Plug 'vim-scripts/marvim' 											"save macros and shit, what kinda macro isnt situation specific tho?
" Plug 'vim-scripts/repeatable-motions.vim' 			"repeat movements/motions
" Plug 'nathanaelkane/vim-indent-guides'
Plug 'lukas-reineke/indent-blankline.nvim'
" Plug 'kopischke/vim-stay'                       "auto-persist position, folds etc on :e etc. bugs in nvim, fix
Plug 'kopischke/vim-fetch'                      "open file to line/col using format from stack traces and similar
" Plug 'lambdalisue/pinkyless.vim' 								"maybe good w a different config
Plug 'blueyed/vim-diminactive'                  "dim inactive windows. love it but maybe a perf issue
" Plug 'mtth/cursorcross.vim'
Plug 'AndrewRadev/linediff.vim'                 "diff two regions in file
" Plug 'skywind3000/vim-preview'                  "commands for preview window. prob not the ones i actually proper need
Plug 'ronakg/quickr-preview.vim'                "preview from quickfix
" Plug 'bfrg/vim-qf-preview'                      "other previewer, test
" Plug 'gfontenot/vim-xcode'
" Plug 'LucHermitte/lh-vim-lib'
" Plug 'LucHermitte/alternate-lite'

" Plug 'huawenyu/new.vim' | Plug 'huawenyu/new-gdb.vim'   "more better gdb integration
" Plug 'epheien/termdbg'                          "pdb for termdebug?
" Plug 'puremourning/vimspector', {'do': 'python3 ./install-gadget.py --all'}

"{{{2					 --- SATNAV YOU A GLONASS															PLUG
" Plug 'itchyny/vim-cursorword'								"lighter than matchmaker.
Plug 'justinmk/vim-sneak'                   "best parts of vim-seek and easymotion in one basically
" Plug 'haya14busa/incsearch.vim'   			    "atm using own version bc they refuse to fix nvim bug
" Plug 'haya14busa/incsearch-fuzzy.vim'				"fuzzysearch for incsearch
Plug 'bronson/vim-visual-star-search'				"search for selection with *
Plug 'mg979/vim-visual-multi', {'branch': 'master'}  "apparently shits on multiple-cursors. but too buggy atm
" Plug 'embear/vim-foldsearch'
" Plug 'tpope/vim-unimpaired' 							"shortcuts for stuff via [], would need to rebind
Plug 'szw/vim-maximizer', 			{'on': 'MaximizerToggle'}	"maximize/restore split
Plug 't9md/vim-choosewin'										"navigate to windows like tmux overlays, including windowswap functionality. Not actually slow, was only feeling problematic bc of binding and timeouts
" Plug 'lacombar/vim-mpage', {'on': 'MPageToggle'} "multipage. view buffer over multiple windows, like a book
" Plug 'Shougo/neoyank.vim' 									"yank history for unite/denite?
" Plug 'tpope/vim-vinegar' 										"netrw betterer
Plug 'Konfekt/FastFold' 										"make folds easier lighter on sys
Plug 'chrisbra/NrrwRgn'											"narrow region, like metabuffer but for babies I guess
Plug 'kshenoy/vim-signature'                "put marks n shit, yo
Plug 'blueyed/vim-qf_resize'
Plug 'folke/which-key.nvim'

"{{{2					 --- B THE DIFFERENCED & ASSORTED LALL									PLUG
Plug 'airblade/vim-gitgutter'
Plug 'tpope/vim-fugitive' | Plug 'tpope/vim-rhubarb'          "git stuff, hub stuff
" Plug 'gregsexton/gitv', {'on': ['Gitv']}
" Plug 'jreybert/vimagit'
" Plug 'lambdalisue/gina.vim'
" Plug 'jaxbot/github-issues.vim'
" Plug 'diraol/vim-easytags'																	"maybe slow...
Plug 'ludovicchabant/vim-gutentags'
" Plug 'vim-scripts/yate' 																		"taglist but from manual ctags
" Plug 'kassio/neoterm' 							               					"the neovim terminal
Plug 'lenovsky/nuake'                "quake term in-nvim
" Plug 'rkitover/vimpager'
" Plug 'lambdalisue/vim-pager' "| Plug 'lambdalisue/vim-manpager'
if !has('nvim')
  Plug 'lambdalisue/vim-rplugin'
  Plug 'ConradIrwin/vim-bracketed-paste' 					"auto paste mode and back. not needed for nvim
endif

"{{{2 				 --- FANCY JOAN FREGERT's FORKS and originals					PLUG
" Plug '~/CODE/VIM/forks--/vim-manpager'
Plug '~/CODE/VIM/forks--/semantic-highlight.vim', {'on': 'SemanticHighlightToggle'} 		"incl patch for guicolors 'jaxbot/semantic-highlight.vim'
" Plug '~/.config/nvim/scripts/ColDevicons' 			"colored devicons in nerdtree, even prettier
Plug '~/CODE/VIM/forks--/vim-numbertoggle' 		"forked 'jeffkreeftmeijer/vim-numbertoggle' auto switch on rel numbers for normal and visual?
Plug '~/CODE/VIM/forks--/vim-cursorword'      "cant remember what i fixed. performance?
Plug '~/CODE/VIM/forks--/vim-sayonara'        "oh wait bwipeout is too much, kills undo history forever etc. but how else get rid of jump garbage? :|

" Plug '~/CODE/VIM/forks--/webcomplete.vim'		"quick fix to not auto-launch chrome if not launched, before proper webcomplete implemented...
Plug '~/CODE/VIM/COLORS/bruvbox' 			"eventual bruvbox
"Plug 'tolgraven/bruvbox' 			"eventual bruvbox
" Plug '~/CODE/VIM/proper-smooth.vim'
" Plug 'tolgraven/proper-smooth.vim'            "super laggy with curr nvim/iterm/tmux etc
" Plug '~/CODE/VIM/LISTA/metabuffer.nvim' " 'tolgraven/metabuffer.nvim'
" Plug '~/CODE/VIM/proper-vim-tmux-nav' "
Plug 'tolgraven/proper-vim-tmux-nav'
Plug 'tolgraven/rainbow_parentheses.vim' ,    {'on': 'RainbowParentheses'}
" Plug '~/CODE/VIM/ale-platformio.vim'
"{{{2					 LSP / TREESITTER STUFF and lua
Plug 'SmiteshP/nvim-navic'
" Plug 'nvim-treesitter/nvim-treesitter-context'
Plug 'nvim-treesitter/nvim-treesitter', {'do': ':TSUpdate'}
Plug 'neovim/nvim-lspconfig'
Plug 'Djancyp/custom-theme.nvim'              "see (all) highlight groups
"}}}
"{{{2					 LAST IN ORDER
Plug 'arakashic/chromatica.nvim',	{'for': ['c', 'cpp', 'ObjC']}		"like color_coded but for nvim

" Plug 'numirias/semshi', {'for': 'python', 'do': ':UpdateRemotePlugins'} "semantic hl for python but nah dunno weird ass defaults...
"}}}
"{{{2 						PLUG END
call plug#end()

" let g:plug_threads 					=24 				"more simult instances when updating plugs
" augroup VimPlug | autocmd!
	" autocmd VimEnter * if len(filter(values(g:plugs), '!isdirectory(v:val.dir)')) | PlugInstall --sync | q | endif	"auto install missing plugins on start
" augroup END
"}}}

endif "vscode guard. If that thing ever becomes usable...
"{{{1          TEMP/SCRATCH/TEST
"
"}}}

"{{{1 				SETTINGS

"{{{2					COLORSCHEME - SET EARLY so vimrc errors dont look gross
" beware tmux fg/bg or lack, terminal fg/bg etc also impact. And colorcolumn usage.
" ALSO: bg0 currently means transparent, meaning bg at #262525 seems to equal None/default.
" makes... some tiny sense something somewhere decides that I guess dunno.
" except kitty had its bg @ 252424 so how'ds that work??
" anyways seems good for color_column, further "transo = nofocus"
let g:bruvbox_number_column 				='bg0_h'
let g:bruvbox_sign_column 					='bg0_h2'
let g:bruvbox_color_column          ='bg0_h2'  "'bg0_h'
let g:bruvbox_fold_column						='bg0_h2'  "test
let g:bruvbox_vert_split            ='bg3'      "i mean irrelevant cause goes insert/normal color directly heh.
" let g:bruvbox_cursorline_bg         ='bg0'      "gross lol
let g:bruvbox_cursorline_bg         ='bg0_m'

" let g:bruvbox_number_column 				='bg0_h' 	"
" let g:bruvbox_sign_column 					='bg0_h2'
" let g:bruvbox_color_column          ='bg0_m'  "'bg0_h'
" let g:bruvbox_fold_column						='bg0'  "test
" let g:bruvbox_vert_split            ='bg1'
let g:bruvbox_italic 				 				=1 				"bold, underline, undercurl already enabled by default
" let g:bruvbox_italicize_strings			=1 				"bold, underline, undercurl already enabled by default
" let g:bruvbox_inverse               =0
let g:bruvbox_invert_selection			=1
" let g:bruvbox_invert_tabline        =0
let g:bruvbox_underline_cursorline	=1
let &background = get(g:, 'bg_forced', 'dark')
colorscheme														bruvbox		"gruvbox
let g:airline_theme 								='bruvbox'
"}}}

if has('nvim')  "{{{2       NEOVIM SPECIFIC
" let $VISUAL =	'nvr --remote-wait'								"--remote-wait-silent
" language en_US                                  "fuckface nvim not respecting LANG erww
  set termguicolors 														"24 bit color, no iterm check bc tmux
  let &t_8u = "\<Esc>[58;2;%lu;%lu;%lum"
  
  set guicursor=n-c:block-Cursor,v:block-vCursor,i-ci-ve:ver25,r-cr:hor20,o:hor50
		  \,a:blinkwait2500-blinkoff200-blinkon0
		  \,sm:block-blinkwait175-blinkoff150-blinkon175
		  " \,a:blinkwait2500-blinkoff200-blinkon1800
  "default:
  "n-v-c-sm:block,i-ci-ve:ver25,r-cr-o:hor20
  "(normal, visual, commandline, showmatch - block)
  "insert, commandline insert, visual selection exclusive - bar 25%
  "replace, commandline replace, operator pending - underline
  "it seems blink doesnt work, width/height for bar/underline doesnt work highlighting doesnt work...
" endif

set pumblend=20  "fake transparency for pumenu!   
hi PmenuSel blend=10   |" ease for selected.
set noshowcmd 													"something about nvim + tmux flickering issues...
set mouse 									=a 					"no longer autoset in neovim 0.2.0 for some reason? $TERM thing?
set mousemodel							=popup_setpos
set inccommand							=split			"like incsearch but for eg :substitute, showing results on the fly. 'nosplit' same but only for curr visible / without preview window. nvim exclusive feature...


set mousescroll             =ver:1,hor:1 "has PR mainline, patch for now...
" augroup NeovimSpecific | autocmd!
"   autocmd CompleteDone * silent! pclose!
"   " ^ good job writing down why random thing is here. dick
" " autocmd BufEnter term://*		startinsert				 "check how we arrived, first. if from other tab page or something, dont...
" augroup END

else  "{{{2 					         VIM SPECIFIC
  if has('syntax') && !exists('g:syntax_on')
    syntax enable
  endif
  if has('autocmd')
    filetype plugin indent on
  endif

  set encoding 							=utf-8
  set undodir								=~/.vim/undo 				"nvim = XDG_DATA_HOME used otherwise which is better anyways
  set backupdir							=~/.vim/backup
  set dir 									=~/.vim/swap
  set viewdir 							=~/.vim/view
  set autoread 																	" auto reload changed file
  set wildmenu
  set laststatus						=2 									"2 = statusline even if just one pane/window
endif


"{{{2 				AUTOCMDS

let g:colorcolumn_width              =80
let g:colorcolumn_orig               =join(range(g:colorcolumn_width,240),',')
augroup Focus | autocmd!
  autocmd FocusGained,BufEnter * silent! checktime
  autocmd FocusLost            * silent! DimInactiveOff |let g:colorcolumn_orig=&colorcolumn
  autocmd FocusGained          * silent! DimInactiveOn  |let &colorcolumn=g:colorcolumn_orig
  "make autoread actually read automatically... once leave+return to window, but that's mostly enough
	" autocmd BufEnter		         * silent! normal! ze
  "CANT PUT COMMENT ON SAME LINE. dirty hack test, fix so horiz view doesnt stay all shitty after windows are resized. need silent! since craps out when returning from FZF terminal window, somehow gets executed before actually leaving terminal?
	" also craps out depending on direction one is switching from? weird  ah, happens if other window is covering cursor before switching from right
augroup END

let g:fuck_deoplete=1
augroup VimStart | autocmd!
  " autocmd InsertEnter *		if !get(g:, "fuck_deoplete", 0) | call DeopleteEnable() | let g:fuck_deoplete=1 | endif
autocmd VimEnter * command! -bang -nargs=* Ag
  \ call fzf#vim#ag(<q-args>, <bang>0 ? fzf#vim#with_preview('up:60%') : fzf#vim#with_preview('right:50%:hidden', '?'), <bang>0)
"wait why is above set by au?
 " When editing a file, jump to the last known valid cursor pos, unless inside an event handler		"is this fucking me? nope something else...
" autocmd BufReadPost *		if line("'\"") >= 1 && line("'\"") <= line("$") | execute "normal! g`\"" | endif
augroup END
"}}}
  
"{{{2 				 LOOK
" set background 							=dark
set number 															"show line numbers
set numberwidth 						=3 					"min numcol width incl 1 space. 3 = eg '97 '. if <100 LOC less offset from curr line/surrounding ones when using relativenumber. default=4
set showmatch matchtime 		=3					"quickly jump to highlighted matching bracket, 3 = 0.2s?
set cursorline 													"hmm maybe turn off since iterm already has line? apparently slows
set showtabline 						=2 					"2 = tabline always. 1 = if multiple... tabs, not buffers :/
set noshowmode 													"dont show normal/insert etc, cause airline does
set shortmess               =atTcA 			"abbr cmdline msgs, truncate long ones, no completion info, no ATTENTION swapfile
set foldminlines 						=2 					"dont fold < 3 lines. 1 is default = 2 lines
set foldopen							 +=jump				"open folds on jumps duh
set foldlevelstart          =1          " default -1. 1 == open first level
set foldcolumn              =0          "enable per filetype, where relevant
set fillchars 							=fold:\ 		" blank space instead of dashes to fill folds. = not += lest get multiple
set fillchars 						 +=vert:│ 		"compare '│' to the '|' "default regular pipe which leaves gaps and looks like shit. but no different unless proper font / rendering? both look same on iterm 3.0, but good on nightly/3.1 (with Fira Code / ligatures). also might be the reason shit goes slowwww when using splits, both in vim and tmux..

set list 															  "show tabs and trails. nah, annoying, autocleanup instead?
let &listchars							='tab:܁ ,trail:·,eol:↵'   "extends:❯,precedes:❮, <- fuck these, just waste ONE ENTIRE CHAR of INFORMATION

let &colorcolumn=g:colorcolumn_orig "fade bg slightly past not 80 but 100 cols bc fuck yall, 43in display innit

"}}}
set ttimeout 		ttimeoutlen	=10					"timeout for keycode sequence. had at 50 earlier, why?
set timeoutlen           		=370 				"timeout for mapped sequences
set updatetime							=50 				"time idle before bg shit runs, CursorHold etc
set redrawtime							=4000				"default 2000. abort hlsearch, inccommand, :match highlighting if takes more than a sec.
set lazyredraw 													"less crazy glitchy spasms but overall even slower?
set maxmempattern           =10000      "up from 1000(kb) for big jsons...
set shiftround
set tabstop=2 shiftwidth=2
set expandtab smarttab									"converts tabs to spaces/inser spaces instead of tatebs at SOL
set textwidth 							=0 					"0 is default so dunno why the fuck mine gets set to 78

set belloff									=mess,spell,wildmode
set title         titlelen  =60         "set title of terminal window running vim. wrap title at 60 chars
set titlestring             =""         "figure out, statusline syntax

set nowrap                              "no wrap by default, def right call, just toggle on with keybind
set whichwrap            	 =<,>,[,],b,s "which keys also move past eol. now arrow, b, w etc
set linebreak 													"wraps a bit smarter
set ignorecase smartcase 								"use case when explicit
set nostartofline 											"keep cursor on same column even on larger jumps
" set smartindent 												"apparently not recommended because something something deprecated and cindent blabla. not sure what difference it makes over regular autoindent.seems to make python kinda retarded?
set autoindent													"whatever the difference is supposed to be
set virtualedit 				 =block,onemore "move cursor independent of available characters, in block visual mode. +move one char past EOL
set wrapscan 								 						"Wrap search at end
set incsearch
set gdefault														"assume /g on :s/
set formatoptions						=jc,ro,ql		"various but vim default =jcroql? py tcqj so nuke t add rol?...
" j = rm comment ch on J, l = ignore if already longer, r = put comment ch on enter, o = ditto on o/O, q = format comments with gq (super fucked with or without, for inline comments...)

" set sessionoptions+=globals,localoptions "blank,buffers,curdir,folds,help,tabpages,winsize,globals,localoptions
set sessionoptions          +=globals   "blank,buffers,curdir,folds,help,tabpages,winsize,globals
set sessionoptions         -=blank	  	"if contains "blank" windows editing a buffer without a name will be restored <-this causing eg nerdtree bs with sessions? lets try
" set sessionoptions=blank,curdir,folds,help,tabpages,winpos "recommended by startify
set undofile	undolevels 		=20000 			"capping a bit seems to make undotree a lil happier. but brings own dangers....
set noswapfile 													"nope, swap's too annoying. how actally disable the stupid warning?		" what no ofc we want a swap file duh, as long as dir is set
" set autowriteall                        "auto write on everything including :e :q etc. no good, use confirm instead...
set autowrite                           "auto write on :b, jumps to other files (<C-I/O>) etc
set confirm 														"prompt instead of error for eg :q and :e
set fileformats 					=unix,dos,mac "default is mac first, so sort
set hidden 															"
" set verbosefile 		=~/.vim/verbosefile "send messages to a file to tail, but what we ought to to instead us per-session so can keep several running at once...

set synmaxcol								=15000				"default 3000, stop syntax highlighting after x cols... should prob toggle it based on linewrap?
set conceallevel=2 concealcursor=nv		  "for neosnippet, according to readme? hmm shouldn't it be switching that on and off automatically like?
set signcolumn              =auto:1-4   "expand signcolumn when got multiple...
set splitbelow													" splits for help etc go below XXX how enable this for everything except preview window? because preview becomes useless when covered by pumenu...
set splitright													"and to the right... meaning 'back... and to the left' has finally lost its staying power. I blame bee movie
set switchbuf 							=usetab 		"open prev/next buffer in split if not already visible somewhere?
set scrolloff=3 sidescrolloff=2 				"autoscrolls before hits end. XXX set smaller bufferlocal vals for preview, quickfix...
set sidescroll 							=1 					"dont jump a zillion columns when scrolling sideways. vim default 0 is bizarre, jumping entire screen. nvim default 1... had at 8, also sorta crap
set winminwidth 						=0 					"fully minimize to side
set winheight 						  =7 					"fully minimize windows 			=3 "so still see some when maximizing
set winminheight 						=4 					"fully minimize windows 			=3 "so still see some when maximizing
set previewheight 					=25 				"regular height of preview window unless otherwise specified
" set noequalalways 						 					"dont fuckpending with window sizes when I open and close others. better this way, then can just equalize w <C-w>= if needed
set equalalways 	  					 					"dont fuckpending with window sizes when I open and close others. better this way, then can just equalize w <C-w>= if needed
set eadirection 						=ver 	      "ver or hor, default 'both'. tells when equalalways should apply
set cmdwinheight						=20         "default 7
set rtp                     +=/opt/homebrew/opt/fzf
if executable('rg') " Use rg over grep
  set grepprg=rg\ --vimgrp
endif


"{{{2 				 COMPLETELY WILD

" set completeopt             =longest,menuone,preview,noinsert,noselect "only correct way to set it
set completeopt             =popup,menuone,noinsert,noselect    "skip longest since deoplete fuzzy fucking that anyways
" set complete               -=i                   "i (scan current and included files) isnt in defaults and seems p good anyways, dont get this
set wildmode                =list:longest,full "tested: longest,full  longest:full  list:longest
" set wildmode                =longest,list "tested: longest,full  longest:full  list:longest
set wildignorecase
set wildignore+=*.o,*.obj,*.pyc,*.so,*.swp,*.pdf,*/.git/*,*/.hg/*,*/.svn/*,bower_components,LICENSE,LICEN*E.*,.DS_Store,.localized,*.zip,*/tmp/*,*/undo/*,*.pyi,__pycache__,*.clj[sc].cache.json,*.cljs.cache.json,*.cljc.cache.json
set wildoptions             =pum,tagfile
"}}}
"{{{2 			 default dump, supposed already set:
" set ruler 																	"show position in file, redundant with airline
" set showcmd 																"show cmds as they are entered? + visual mode selection. apparently fucks nvim/tmux a bit
set viewoptions 						=cursor,curdir,folds,localoptions,slash,unix  "cursor,folds,slash default?
" }}}
"}}}

" {{{1 				SETTINGS FOR PLUGINS
"{{{2					 ASSORTED
" ###FUN IDEA###: export colorscheme and run statusline etc in lights :D no mistaking the mode
let w:tol_sidebarWidth 								=20

let g:zprint#make_autocmd             =v:false
let g:zprint#options_map              ='{:search-config? true}'

let g:proper_smooth_interval          =35   "dunno. default 20

let g:markdown_fenced_languages = ['cpp', 'c', 'css', 'javascript', 'clojure', 'html', 'python', 'bash=sh']

" let g:meta#highlight_group						='IncSearch'  "default mratched text highlight. set up more options!
let g:meta#nerd_font                  =1

let g:maximizer_restore_on_winleave		=1					"undo maximizer if switching from maximized window
" let g:maximizer_set_mapping_with_bang 		=1    "set default action to restore to pre-maximized state even if changed (not really relevant when vimleave opt set...)
let g:maximizer_default_mapping_key		='<M-m>'		"shared with tmux through integration. <prefix>z to force tmux zoom from inside vim

let g:suda_smart_edit                 =1



let g:taboo_tabline										=0					"dont fuck with the tabline, just handle tab naming
let g:taboo_renamed_tab_format        ='%N%U%l' "' %l%m'  "default ' [%l]%m' also   
let g:taboo_tab_format                ='%N%U%f' "N=tab nr, u=num windows unicode in active tab, f=name of first buffer, default ' %f%m ' (m=mod flag, useless since got colors for that, also default * breaks airline...)
let g:taboo_modified_tab_flag         =''
let g:taboo_unnamed_tab_label         ='<>'

let g:autojump_executable							='/usr/local/etc/autojump.sh'

" let g:better_whitespace_enabled       =1
let g:strip_whitespace_on_save        =1
let g:strip_only_modified_lines       =1
let g:strip_whitespace_confirm        =0  "safe since only self-induced is auto stripped
let g:current_line_whitespace_disabled_soft=1
let g:better_whitespace_operator      ='_s'
nmap <silent><Leader>ws :ToggleWhitespace<CR>|  "careful, w s is swap windows...
" let g:better_whitespace_guicolor      ='assholes'
hi! link ExtraWhitespace BruvboxRedBg
let g:better_whitespace_filetypes_blacklist= [
      \'diff', 'gitcommit', 'unite', 'qf', 'help', 'markdown', 'startity']

let g:choosewin_label									='123456789'
let g:choosewin_tablabel							='ABCDEFGHI'
let g:choosewin_label_fill						=0
let g:choosewin_label_padding         =0

let g:choosewin_overlay_enable				=0		"cool in theory but SUPER DANGEROUS as it fucks with undolevels and fails to restore it properly and also fucking lands you in fucking insert mode = FUCKKK

" let g:choosewin_color_label          ={'gui':['DarkGreen', 'white', 'bold'], 'cterm': [ 22, 15,'bold'] }
" let g:choosewin_color_label_current  ={'gui':['LimeGreen', 'black', 'bold'], 'cterm': [ 40, 16, 'bold'] }
" let g:choosewin_color_other          ={'gui':['gray20', 'black'], 'cterm': [ 240, 0] }
" let g:choosewin_color_land           ={'gui':[ 'LawnGreen', 'Black', 'bold,underline'], 'cterm': ['magenta', 'white'] }
" let g:choosewin_color_overlay          { 'gui': ['DarkGreen', 'DarkGreen' ], 'cterm': [ 22, 22 ] },
" let g:choosewin_color_overlay_current  { 'gui': ['LimeGreen', 'LimeGreen' ], 'cterm': [ 40, 40 ] },
" let g:choosewin_color_shade          ={'gui':[ '', '#777777'], 'cterm': ['', 'grey'] }

let g:choosewin_keymap = {
\ '0':     'tab_first', '$':  'tab_last',
\ 'j':     'tab_prev',  'k':  'tab_next',
\ 'p':     'tab_prev',  'n':  'tab_next',
\ 'x':     'tab_close', 'q':  'tab_close',
\ '-':     'previous',  'z':  'previous',  'w':  'previous',  "\<Tab>":  'previous',
\ 's':     'swap',      'S':  'swap_stay',
\ "\<CR>": 'win_land',
\ }
let g:choosewin_label_align           ='left'


" let g:diminactive_enable_focus				=1				"dim every window when vim doesnt have focus
let g:diminactive_enable_focus				=0				"try off for transp ting. issue is reverses behavior: only active gets transp..
let g:diminactive_max_cols            =g:colorcolumn_width
" let g:diminactive_buftype_blacklist		=['nofile', 'nowrite', 'acwrite', 'quickfix'] ", 'help']
let g:diminactive_buftype_blacklist		=['acwrite', 'quickfix'] ", 'help']
let g:diminactive_filetype_blacklist  =['startify']

let g:indent_guides_enable_on_vim_startup =1
let g:indent_guides_indent_levels					=12
let g:indent_guides_start_level           =2
let g:indent_guides_auto_colors           =0
let g:indent_guides_color_change_percent	=5
let g:indent_guides_guide_size            =2		"doesnt work with tabs ugh.
let g:indent_guides_exclude_filetypes			=['help', 'nerdtree', 'undotree', 'tagbar', 'startify', 'nofile', 'quickfix', 'clojure']

let g:linediff_buffer_type          ='scratch'

let g:nvim_ipy_perform_mappings				=0

let g:neoterm_repl_python             ='ptipython'
let g:neoterm_autoinsert              =1
augroup Terminal | autocmd!
  autocmd BufEnter neoterm            i
augroup END "enter terminal insert automaticallh
" let g:neoterm_keep_term_open          =0        "
let g:neoterm_automap_keys						=''  "lol 0 causes it to map 0 key
" let g:neoterm_split_on_tnew						=0	"deprecated
let g:vim_json_syntax_conceal =1

let g:easy_align_ignore_comment				=0				"dont skip aligning comments

let g:SignatureEnabledAtStartup				=1

" let g:cursorcross_dynamic							='c'			"c = auto cursorline, dont touch abything else. w = disable for other windows. l = fuckoff
" let g:cursorcross_mappings						=0
" " let g:cursorcross_exceptions					=[]

let g:ranger_map_keys									=0
" let g:ranger_replace_netrw            =1

let g:indent_detector_echolevel_write =0				"don't spew every fucking write ugH
let g:indent_detector_echolevel_enter =0				"don't spew ever actually. just set the setsings and stfu

let g:quickr_preview_keymaps          =0
let g:quickr_preview_on_cursor        =1
let g:quickr_preview_size             ='20'
let g:quickr_preview_position         ='below'
let g:quickr_preview_modifiable       =0
let g:quickr_preview_line_hl          ="CursorLineInvert"
" however makes more sense to create localleader or temp straight mappings
" when start debugger, right...
let g:neobugger_leader                ='+'      "+ p useless in normal yeah?
nnoremap <silent>+n    :TNext<CR>           |" Step over
nnoremap <silent>+s    :TStep<CR>           |" Step in
nnoremap <silent>+f    :TFinish<CR>         |" Return from current function
nnoremap <silent>+c    :TContinue<CR>       |" Continue
nnoremap <silent>+t    :TLocateCursor<CR>   |" Run to cursor?
nnoremap <silent>+b    :TToggleBreak<CR>    |" Toggle breakpoint in current line
nnoremap <silent>+o    :TSendCommand<CR>    |" Send command to debugger
nmap     <silent>+n    <Plug>VimspectorStepOver
nmap     <silent>+s    <Plug>VimspectorStepInto
nmap     <silent>+f    <Plug>VimspectorStepOut
nmap     <silent>+c    <Plug>VimspectorContinue
nmap     <silent>+fb   <Plug>VimspectorAddFunctionBreakpoint
nmap     <silent>+b    <Plug>VimspectorToggleBreakpoint
nmap     <silent>+p    <Plug>VimspectorPause
nmap     <silent>+x    <Plug>VimspectorStop
nmap     <silent>+r    <Plug>VimspectorRestart
"}}}

"{{{2 				 ALE
" let g:coc_disable_welp_nope?

" linters n shit:
" luarocks install luacheck
" npm install -g jshint eslint "prettier-eslint(?)
" pip install -U vim-vint yamllint
" pip3 install -U flake8 mypy yapf pylint
" gem install reek rubocop
" let g:ale_emit_conflict_warnings					=0
let g:ale_enabled                         =0
let g:ale_warn_about_trailing_whitespace 	=0
let g:ale_set_signs 										 	=1
let g:ale_sign_column_always 						 	=0
let g:ale_sign_error 										 	=' ' 		"'!' '>>'
" let g:ale_sign_warning 									 	=' '   "' ' "' ' 			"'?' ''
let g:ale_sign_warning 									 	=g:bruvbox_glyph.warning
let g:ale_sign_info                       ='ℹ '  "'' '
let g:ale_sign_style_error                =' '
let g:ale_sign_style_warning              =' ' "''
" let g:ale_statusline_format 						 	=['%d ', '%d ', '']
let g:ale_statusline_format 						 	=['%d '.g:ale_sign_error, '%d '.g:ale_sign_error, '']
let g:ale_echo_msg_format                 ='%severity% %code%: %s (%linter%)'
let g:ale_echo_msg_error_str              =g:ale_sign_error
let g:ale_echo_msg_warning_str            =g:ale_sign_warning
let g:ale_echo_msg_info_str               =g:ale_sign_info
let g:sign_open_lnum =''
let g:sign_close_lnum =''

let g:ale_open_list 										 	=0 "auto open loclist. would be good but opens for every fucking window (duh) and bugs out on close
" let g:ale_open_list 										 	=1 "auto open loclist. too annoying
" let g:ale_set_quickfix                    =0
" let g:ale_lint_delay 										 	=&timeoutlen
let g:ale_lint_on_text_changed 						='always'  "hmm
let g:ale_lint_delay 										 	=&updatetime  "only applies to textchanged
let g:ale_echo_delay                      =250
let g:ale_lint_on_insert_leave            =0      "somehow seems to slow down insertleave even tho should be async etc??
let g:ale_virtualtext_cursor              =1
let g:ale_virtualtext_prefix              =' '.g:bruvbox_glyph.arrow_opened_lined.' '
hi link ALEVirtualTextError            BruvboxRedSignFaded
hi link ALEVirtualTextWarning          BruvboxYellowSignFaded
hi link ALEVirtualTextInfo             BruvboxBlueSignFaded
" hi link ALEVirtualTextStyleError       BruvboxRedSignFaded
" hi link ALEVirtualTextStyleWarning     BruvboxRedSignFaded
"eh below not working, fucking clangtidy still spewing...
" XXX HOW THROTTLE CPPCHECK?
" let g:ale_linters                         ={'cpp': ['clangcheck', 'clangformat', 'cppcheck']} "fuck clangtidy
let g:ale_linters                         ={
      \ 'javascript': [],
      \ 'cpp': ['gcc'],
      \ 'python': ['pyls', 'jedils', 'ruff']}
      " \ 'clojure': ['clj-kondo']}
      " \ 'python': 'all'}
      " \ 'cpp': ['gcc'],
      " \ 'cpp': ['gcc', 'clang'],
      " \ 'python': ['pyls', 'mypy']}
      " \ 'clojure': ['clojure_check', 'clj-kondo']} "fuck clangtidy
      " eastwood makes mount reload shit (bad) then clojure_check reads logs as errors loll

" let g:ale_linters_ignore={
"       \'cpp': ['cppcheck', 'clang', 'ccls', 'clangtidy'],
"       \'clojure': ['joker']}
" clangtidy ofc has clang attr errors, figure out what clion does that makes it work...
      " \'cpp': ['cquery', 'cppcheck', 'clang'],
" default for some reason:
" {
" \   'csh': ['shell'],
" \   'elixir': ['credo', 'dialyxir', 'dogma'],
" \   'go': ['gofmt', 'golint', 'go vet'],
" \   'hack': ['hack'],
" \   'help': [],
" \   'perl': ['perlcritic'],
" \   'perl6': [],
" \   'python': ['flake8', 'mypy', 'pylint'],
" \   'rust': ['cargo'],
" \   'spec': [],
" \   'text': [],
" \   'vue': ['eslint', 'vls'],
" \   'zsh': ['shell'],
" \}
"
" ESP32 BULLSHIT
" let g:ale_cpp_gcc_executable  ='xtensa-lx106-elf-gcc' 
" should be local haha...
" let g:ale_cpp_gcc_executable  ='xtensa-esp32-elf-gcc'
" let g:ale_cpp_gcc_options    ='-std=c++17 -fsyntax-only -fno-rtti -Wno-unused-function -Wno-unused-variable -fexceptions -mlongcalls -mtext-section-literals -falign-functions=4 -U__STRICT_ANSI__ -ffunction-sections -fdata-sections -Wall -Wextra'
" let g:ale_cpp_clang_executable  =$HOME.'/CODE/pixTol/clang/llvm_build/bin/clang'
" let g:ale_cpp_clang_options    ='-target xtensa -Qunused-arguments -Wno-error=unused-command-line-argument -Wno-error=unused-command-line-argument-hard-error-in-future -std=c++17 -fsyntax-only -fno-rtti -fexceptions -U__STRICT_ANSI__ -Wall -Wextra -Wno-unused-function -Wno-unused-variable -Wno-error'
" on start also gotta do:
" CompileDbPathIfExists build/compile_commands.json

let g:ale_c_parse_makefile                =0 "1 gives errors. test if helps pio (with makefile from pio --ide clion)
let g:ale_c_parse_compile_commands        =1 "1 parses but fucks up with spaces...
" let g:ale_c_build_dir_names               =['build']
let g:ale_c_build_dir_names               =[$HOME.'/CODE/pixTol/pixTol-ESP/build', 'build']
" let g:ale_c_cppcheck_options              =''

let g:ale_use_global_executables          =1
let g:ale_python_flake8_args 							='--ignore=E501,C0111'
" let g:ale_python_flake8_executable 				='python3'
" let g:ale_python_pylint_executable 				='python3'   " or 'python' for Python 2
" let g:ale_python_pylint_options = '-rcfile /path/to/pylint.rc'
let g:ale_python_mypy_options 						='--ignore-missing-imports' "dont complain unless asked, dumbass

let g:ale_ignore_2_4_warnings             =1  "something about ruby dunno

" let g:ale_javascript_eslint_options       ='{
"       \"parserOptions": {
"       \  "ecmaVersion": 6,
"       \  "esversion": 6,
"       \  "ecmaFeatures": {
"       \      "jsx": false
"       \  }
"       \ },
"       \"rules": {
"       \  "semi": "error"
"       \ }
"       \ }'

" NOTE: ALE's built-in clj-kondo linter doesn't handle col ranges, which
" breaks the highlighting when using neovim's built-in diagnostics API.

function! InitAleKondo()
    call ale#Set('clojure_clj_kondo_options', '--cache --config ''{:output {:format :json}}'' --config-dir ''/Users/tol/CODE2/polytope/dev/.clj-kondo''')

    function! GetCljKondoCommand(buffer) abort
        let l:options = ale#Var(a:buffer, 'clojure_clj_kondo_options')

        let l:command = 'clj-kondo'
        \   . ale#Pad(l:options)
        \   . ' --lint -'
        \   . ' --filename %s'

        return l:command
    endfunction

    function! HandleCljKondoJSON(buffer, lines) abort
        let l:findings = json_decode(join(a:lines, ''))['findings']
        let l:output = []
        for l:finding in l:findings
            let l:type = l:finding.level ==# 'warning' ? 'W' : 'E'
            let l:end_row = get(l:finding, 'end-row', l:finding.row)
            let l:end_col = get(l:finding, 'end-col', l:finding.col + 1) - 1
            call add(l:output, {
            \   'lnum': l:finding.row,
            \   'col': l:finding.col,
            \   'end_lnum': l:end_row,
            \   'end_col': l:end_col,
            \   'text': l:finding.message,
            \   'type': l:type,
            \})
        endfor
        return l:output
    endfunction

    call ale#linter#Define('clojure', {
    \   'name': 'clj-kondo-fixed',
    \   'output_stream': 'stdout',
    \   'executable': 'clj-kondo',
    \   'command': function('GetCljKondoCommand'),
    \   'callback': 'HandleCljKondoJSON',
    \})

    call ale#fix#registry#Add('cljstyle',
                            \ 'CljstyleFix',
                            \ ['clj', 'cljc', 'cljs', 'edn'],
                            \ 'Fix Clojure/EDN with cljstyle.')

    call ale#linter#PreventLoading('clojure')
endfunction

augroup AleKondo | autocmd!
    " run ale if enabled...
augroup END

highlight ALEWarning gui=underline
highlight ALEError gui=underline
" highlight ALEVirtualTextError guifg=DarkRed
" highlight ALEVirtualTextWarning guifg=DarkYellow

let g:ale_fixers                         ={
      \ 'javascript': [],
      \ 'python': ['autoimport', 'isort', 'trim_whitespace']}

let g:ale_linters                         ={
      \ 'javascript': [],
      \ 'cpp': ['gcc'],
      \ 'python': ['pyls', 'jedils', 'ruff'],
      \ 'clojure': ['clj-kondo-fixed']}

let g:ale_python_auto_poetry = 1

" coc
"{{{2 				 AIRLINE
"find reasonable alt for cprintf to touchbar, dump LSP stuff (auto-hover, fancy actions etc) in there...
"investigate hammerspoons undocumented crap
let g:airline_powerline_fonts 										=1      "otherwise, if doc is utf8 it uses crappy unicode ones
let g:airline_left_sep 														=''   "'⮀'    "  vs ⮀ '', █ sucks bc no scaling vertically...
let g:airline_left_alt_sep 												=''   "' '    "'│' 	|
let g:airline_right_sep 													=''     "''
let g:airline_right_alt_sep 											=''     "'│'
let g:airline_skip_empty_sections 								=1      "only for active window, so pretty much requires either not having right sep or like making fg=bg otherwise
let g:airline_exclude_preview                     =1			"(dont) let preview window be
let g:airline_inactive_collapse										=0
let g:airline_highlighting_cache                  =1
let g:airline_focuslost_inactive                  =1      "slows down a bit but haha hardly as much as DimInactive...
let g:airline_extensions                          =['tabline']     "test disable extensions for performance
"{{{3          TABLINE EXTENSION
let g:airline#extensions#tabline#enabled 					=1
let g:airline#extensions#tabline#left_sep 				=''      "' ' '  
let g:airline#extensions#tabline#left_alt_sep 		=''    "'  ' '│'
let g:airline#extensions#tabline#right_sep 				=''     "' '
let g:airline#extensions#tabline#right_alt_sep 		=''       "'  ' '│'
" let g:airline#extensions#tabline#left_sep 				=''      "' ' '  
" let g:airline#extensions#tabline#left_alt_sep 		=' '    "'  ' '│'
" let g:airline#extensions#tabline#right_sep 				=' '     "' '
" let g:airline#extensions#tabline#right_alt_sep 		=' '       "'  ' '│'
let g:airline#extensions#tabline#tabs_label 			="FUCKERJ"
"'T' "' '	"'T'
let g:airline#extensions#tabline#buffers_label 		='B' "'B' 	"'' 
let g:airline#extensions#tabline#overflow_marker  ='…'

let g:airline#extensions#tabline#show_tab_nr      =0      "taboo handles everything
let g:airline#extensions#tabline#tab_nr_type      =1      "show both tab nr and amount of splits
let g:airline#extensions#tabline#show_tab_type 		=0			"shows whether is displaying tabs or buffers
let g:airline#extensions#tabline#show_splits			=0
let g:airline#extensions#tabline#show_close_button=0
let g:airline#extensions#tabline#fnamecollapse 		=1			"collapse parent dirs (if shown)
let g:airline#extensions#tabline#fnamemod 				=':t' 	"Just buf/filename no path in tabs
let g:airline#extensions#tabline#fnametruncate    =7
let g:airline#extensions#tabline#formatter 				='unique_tail_improved'

let g:airline#extensions#tabline#buffer_idx_format={'0':'⁰', '1':'¹', '2':'²', '3':'³', '4':'⁴',
                                                  \ '5':'⁵', '6':'⁶', '7':'⁷', '8':'⁸', '9':'⁹' }	"is original but stopped working for some reason? Inc now when explicitly def'd
let g:airline#extensions#tabline#buffer_nr_show 	=0
let g:airline#extensions#tabline#buffer_nr_format ='%s '  "'%s '   "'%s  '
" let g:airline#extensions#tabline#buffer_idx_mode 	=1 			"something about switching buffers not tabs, sux

let g:airline#extensions#tabline#exclude_preview	=1
let g:airline#extensions#tabline#excludes         =['fish', 'NERD_tree_1', 'NERD_tree', '__Tagbar__.1']		"only works in buffer mode, not when got multiple tabs...
let g:airline#extensions#tabline#ignore_bufadd_pat=
\'\c\vgundo|undotree|vimfiler|tagbar|nerd_tree|nerdtree|buffergator|ctrlp|fzf|vimplug|preview|previewwindow' "avoids unnessesary redraw
"}}}

"shorter mode names. has  for I, put somewhere with check for devicons first i guess
let g:airline_mode_map 	= { '__': '-', 'n': '𝗡', 'i': '𝐈', 'R': 'R', 'c': 'C',
													\ 'v': 'v', 'V': 'V  ', '': 'V ▢',
													\ 's': 's', 'S': 'S  ', '': 'S ▢'}

let g:airline#extensions#cursormode#enabled =0
" let g:cursormode_color_map = { "nlight": '#333333',  "ndark": '#BBBBBB',
"     \     "i": g:airline#themes#{g:airline_theme}#palette.insert.airline_a[1],
"     \     "R": g:airline#themes#{g:airline_theme}#palette.replace.airline_a[1],
"     \     "v": g:airline#themes#{g:airline_theme}#palette.visual.airline_a[1],
"     \     "V": g:airline#themes#{g:airline_theme}#palette.visual.airline_a[1],
"     \"\<C-V>": g:airline#themes#{g:airline_theme}#palette.visual.airline_a[1], }

let g:airline#extensions#default#section_use_groupitems =0 "test if 0 helps colors, yup sure does
let g:airline#extensions#default#formatter 				='short_path' "'default'	"dont think this affects anything...
let g:airline#extensions#default#layout=[['a', 'c', 'b', 'gutter'],
																				\['error', 'warning', 'y', 'x', 'z']]
																				" \['error', 'warning', 'x', 'z']] "hide section y with filetype bs bc doesnt seem to stick when I try to repurpose it?
let g:airline#extensions#default#section_truncate_width ={
    \ 'a': 6, 'c': 30, 'b': 60,
		\ 'x': 90, 'y': 72, 'z': 40,  'warning': 70, 'error': 79 }

let g:airline#extensions#whitespace#enabled 			=0
let g:airline#extensions#ale#warning_symbol 			=g:ale_sign_error
let g:airline#extensions#ale#error_symbol 				=g:ale_sign_warning
let g:airline#extensions#ale#open_lnum_symbol     =g:sign_open_lnum
let g:airline#extensions#ale#close_lnum_symbol    =g:sign_close_lnum "')'

let g:airline#extensions#lsp#error_symbol      =g:ale_sign_error
let g:airline#extensions#lsp#warning_symbol    =g:ale_sign_warning
let g:airline#extensions#lsp#open_lnum_symbol  =g:sign_open_lnum
let g:airline#extensions#lsp#close_lnum_symbol =g:sign_close_lnum

let g:airline#extensions#languageclient#error_symbol      =g:ale_sign_error
let g:airline#extensions#languageclient#warning_symbol    =g:ale_sign_warning
let g:airline#extensions#languageclient#open_lnum_symbol  =g:sign_open_lnum
let g:airline#extensions#languageclient#close_lnum_symbol =g:sign_close_lnum

let g:airline#extensions#coc#error_symbol         =g:ale_sign_error
let g:airline#extensions#coc#warning_symbol       =g:ale_sign_warning
" let g:airline#extensions#coc#stl_format_err       =g:sign_open_lnum
" let g:airline#extensions#coc#stl_format_warn      =g:sign_close_lnum

if !exists('g:airline_symbols') | let g:airline_symbols = {} | endif
let g:airline_symbols.linenr 				=''  "' '    " 	''
let g:airline_symbols.maxlinenr 		=''
let g:airline_symbols.paste         ='ρ'       "curr 'PASTE'
let g:airline_symbols.spell         ='Ꞩ'       " 'SPELL'
let g:airline_symbols.modified      ='◈'  "'◈ ' "'+'  "no need right since color differs?   was trying some emoji symbols but they cause bg to bug out so no
let g:airline_symbols.dirty         ='✗'           "default emoji travesty fucks with tmux, kitty or whatebver it is... but need change font color ughh

let g:airline#extensions#gutentags#enabled        =0
let g:airline#extensions#tagbar#enabled 					=0
let g:airline#extensions#fugitiveline#enabled     =0 "fucks formatting of reg files so uhh
let g:airline#extensions#hunks#non_zero_only      =1
let g:airline#parts#ffenc#skip_expected_string    ='utf-8[unix]'

function! AirlineHunksColored()
	call airline#parts#define_function('hunk_added',    'AirlineHunkAdded')
	call airline#parts#define_function('hunk_changed',  'AirlineHunkChanged')
	call airline#parts#define_function('hunk_deleted',  'AirlineHunkDeleted')
	call airline#parts#define_accent(  'hunk_added',    'green')
	call airline#parts#define_accent(  'hunk_changed',  'yellow')
	call airline#parts#define_accent(  'hunk_deleted',  'red')
	let g:airline_section_b = airline#section#create(['hunk_added', 'hunk_changed', 'hunk_deleted', 'branch', ' '])
endfunction
function! AirlineHunkAdded()
	let g:hunk_summary = GitGutterGetHunkSummary()      "this works but feels... uh, hacky
	if g:hunk_summary[0] == 0 | return '' | else | return g:hunk_summary[0] .' ' | endif
endfunction
function! AirlineHunkChanged()
  if g:hunk_summary[1] == 0 | return '' | else | return g:hunk_summary[1] .' ' | endif
endfunction
function! AirlineHunkDeleted()
  if g:hunk_summary[2] == 0 | return '' | else | return g:hunk_summary[2] .' ' | endif
endfunction


let g:airline#extensions#branch#enbled						=0			"0 temp test if can avoid git bug until i figure it out
let g:airline#extensions#branch#format            =2  "truncate non-tail of branch
let g:airline#extensions#branch#displayed_head_limit=25
let g:airline#extensions#branch#format   ='AirlineCustomBranchName'
function! AirlineCustomBranchName(name)
	if		 a:name == 'master'	|| a:name == 'main'	| let name = 'm'
	elseif a:name == 'develop'  | let name = 'd'
	elseif a:name == 'stable'		| let name = 's'
	else    | let name = a:name | endif   | return name
endfunction
function! AirlineWindowNumber(...)          "adds window number to the left of section A, in style of section c...
		let builder = a:1 | let context = a:2
		call builder.add_section('airline_c', ' %{tabpagewinnr(tabpagenr())} ')
		return 0
endfunction

function! AirlineInit()
  call airline#add_statusline_func('AirlineWindowNumber')
  call airline#add_inactive_statusline_func('AirlineWindowNumber')
	let g:airline_section_z =airline#section#create_right(['%L', '%2v']) "lines in file, cursor col...
  " let g:airline_section_c =expand('%:~:.') "failed try fix default not using ~

  "neither of these work...
	" let g:airline_section_y =airline#section#create_right(['%-0.30{getcwd()}'])
	call AirlineHunksColored() "test whether fucking performance

 call airline#parts#define_minwidth('branch', 80)
 call airline#parts#define_minwidth('hunks', 60)
 call airline#parts#define_minwidth('error', 90)
 call airline#parts#define_minwidth('warning', 100)
 call airline#parts#define_minwidth('y', 130)


 let g:airline#extensions#default#section_truncate_width = {
      \ 'b': 79,
      \ 'x': 60,
      \ 'y': 80,
      \ 'z': 45,
      \ 'warning': 80,
      \ 'error': 80,
      \ }
  "{{{3 testing/examples
  "when did this get uncommented??
	call airline#parts#define_function('cwd', 'AirlineStatusLineCWD')
	call airline#parts#define_condition('cwd', 'getcwd() =~ "work_dir"')
	call airline#parts#define_minwidth('cwd', 90)
	" let g:airline_section_y = airline#section#create_right(['cwd', '%t'])
	" let g:airline_section_y = airline#section#create_right(['%{getcwd()}', '%t'])
	" let g:airline_section_b = airline#section#create_left(['hunks', 'branch'])
	" let g:airline_section_b 													=expand('%:~:h') "should show just dir
	":p full path :h head last component removed, :t tail last only, :r root one ext rm, :e extension only
	" let g:airline_section_y = airline#section#create(['%p'])
	" let g:airline_section_z ='
	" 			\%#__accent_bold#%p%#__restore__#
	" 			\%L
	" 			\%{airline#util#wrap(airline#extensions#windowswap#get_status(), 0)}
	" 			\%#__accent_bold#%4l%#__restore__#
	" 			\%{g:airline_symbols.linenr}%#__restore__#
	" 			\%3v
	" 			\%{g:airline_symbols.maxlinenr}'
" call airline#add_statusline_func('AirlineTolStatusline_Right') "}}}
  AirlineRefresh  "need extra redraw to put my mods in?
endfunction


"{{{3  testing
function! AirlineTolStatusline_Right(...)
	let builder = a:1 " first variable is the statusline builder WARNING: the API for the builder is not finalized and may change
	" call builder.add_section('Normal', '%f')
	" call builder.add_section('WarningMsg', '%{getcwd()}')
	call builder.split()
	call builder.add_section('airline_z', '**%p%%')

	"%{v:register} put in statusline somewhere, shows curr active register.
	" also want latest/curr activated search, maybe? good yo know what happens on ctrl-m
	" GOOD TO REMEMBER:
	" can honestly use both the low tmux statusbar, but also pane statusbars as proxy dumping ground for extra info, should I need it.
	" Thinking like showing maybe the first ~10-15 chars of what's currently in the os clipboard / vim unnamed general.
	return 1 " tell the core to use the contents of the builder
endfunction

function! AirlineStatusLineCWD()
	let l:pwd = exists('$PWD') ? $PWD : getcwd()
	return substitute(fnamemodify(l:pwd, ':~'), '\(\~\?/[^/]*/\).*\(/.\{40\}\)', '\1...\2', '')
endfunction
function! AirlineThemePatch(palette)
	if g:airline_theme == 'bubblegum'
		" for colors in values(a:palette.inactive)
		" 	let colors[3] = 245
		" endfor
	endif
endfunction
" let g:airline_theme_patch_func = 'AirlineThemePatch'


" "}}}

augroup AirlineMods | autocmd!
	autocmd User AirlineAfterInit call AirlineInit()
  " autocmd User AirlineAfterInit  AirlineRefresh "need extra redraw to put my mods in
augroup END
"}}}

"{{{2					 NETRW
let g:netrw_banner												=0		"no top help bs
let g:netrw_browse_split									=4		"open files in prev window
let g:netrw_silent												=0
let g:netrw_liststyle											=3		"tree view
let g:loaded_netrwPlugin                  =1      "eh dunno but it's redefining autocmds and i barely use it so w/e

"{{{2 				 NERDTree
let NERDTreeShowHidden										=1
let NERDTreeWinSize												=w:tol_sidebarWidth
let NERDTreeMinimalUI											=1 		"removes help clutter but also .. to go up?
let NERDTreeHighlightCursorline 					=1
let NERDTreeRespectWildIgnore							=1 		"shared filter
let NERDTreeChDirMode											=2 		"change vim cwd with NERDTree root
let NERDTreeMouseMode 										=2 		"open dirs(2) +files(3, annoying) with single-click
let NERDTreeShowBookmarks 								=1 		"auto show bookmarks
" let NERDTreeBookmarksFile 								=$HOME .'/.vim/.NERDTreeBookmarks'
let NERDTreeCascadeOpenSingleChildDir 		=1 		"open multi dirs if just one inside
let NERDTreeAutoDeleteBuffer 							=1 		"delete buffer when rm file via nerd menu
let NERDTreeCreatePrefix 									='silent keepjumps'
let g:webdevicons_conceal_nerdtree_brackets=1
let g:NERDTreeDirArrowExpandable 					='' "'▸'   
let g:NERDTreeDirArrowCollapsible 				=''  "'' "'▾'   

"{{{2		 			 DEVICONS

let g:WebDevIconsUnicodeDecorateFolderNodes 	=1 	      "icons for folders
" let g:DevIconsEnableFoldersOpenClose 				=1        "pretty but buggy offsets
let g:DevIconsEnableFolderExtensionPatternMatching =1   "whatever that means
let g:WebDevIconsUnicodeGlyphDoubleWidth 			=1        "double/single padding, no effect on terminal or guifont font
let g:WebDevIconsNerdTreeAfterGlyphPadding 		=' ' 	    "amount of space after the glyph
let g:WebDevIconsDisableDefaultFolderSymbolColorFromNERDTreeDir =0
let g:WebDevIconsDisableDefaultFileSymbolColorFromNERDTreeFile  =0
let g:NERDTreeHighlightFolders                =1
let g:NERDTreeFileExtensionHighlightFullName  =0
let g:NERDTreeExactMatchHighlightFullName     =0
let g:NERDTreePatternMatchHighlightFullName   =0
"Just fucks up spacing unless git symbol plug is active. should make auto toggle on/off depending on whether in git dir?
" let g:WebDevIconsNerdTreeGitPluginForceVAlign =1 	      "1 is supposed to force extra padding so filetype icons line up vertically


"{{{3 					COLDEVICONS
let g:coldevicons_filetypes  									='nerdtree,startify,ctrlp,denite'     "default: '*'

"}}}
"{{{3 					EXTRA MANUAL DEVICONS
" let g:WebDevIconsUnicodeDecorateFileNodesPatternSymbols ={} " needed
" let g:WebDevIconsUnicodeDecorateFileNodesPatternSymbols['.*jquery.*\.js$'] = 'ƛ'

" let g:WebDevIconsUnicodeDecorateFileNodesPatternSymbols['.*rc'] 		=''
" let g:WebDevIconsUnicodeDecorateFileNodesPatternSymbols['.*node'] 	='' "  
" let g:WebDevIconsUnicodeDecorateFileNodesPatternSymbols['.*npm'] 		=''
" let g:WebDevIconsUnicodeDecorateFileNodesPatternSymbols['.*python'] =''
" let g:WebDevIconsUnicodeDecorateFileNodesPatternSymbols['.*pip'] 		=''
" let g:WebDevIconsUnicodeDecorateFileNodesPatternSymbols['.*vim'] 		=''
" let g:WebDevIconsUnicodeDecorateFileNodesPatternSymbols['.*Google'] =''
" let g:WebDevIconsUnicodeDecorateFileNodesPatternSymbols['.Trash'] 	=''
" let g:WebDevIconsUnicodeDecorateFileNodesPatternSymbols['.*docker'] =''
" let g:WebDevIconsUnicodeDecorateFileNodesPatternSymbols['.config'] 	=''

"{{{3 					COLORS from unused addon
let g:NERDTreeFileExtensionHighlightFullName 	=0
let g:NERDTreeExactMatchHighlightFullName 		=0
let g:NERDTreePatternMatchHighlightFullName 	=0
" let g:NERDTreeHighlightFolders 								=1 "enables folder icon highlighting using exact match
let g:NERDTreeHighlightFoldersFullName 				=0 "highlights the folder name
" let g:NERDTreeLimitedSyntax 									=1 "chill out checking for uncommon file extensions
let g:NERDTreeExtensionHighlightColor = {}
"}}}
"{{{2 				 STARTIFY

" let g:startify_disable_at_vimenter 				=1 		"disable autoload when got own mechanism for that+nerdtree
let g:startify_session_autoload 					=1 		"not working afaict?
let g:startify_session_persistence    		=0 		"_too buggy_, works but FUCKSEVERYTHINGonceinawhile
let g:startify_session_sort 							=0
let g:startify_session_before_save=[
      \ 'silent! NERDTreeClose', 'silent! TagbarClose',
      \ 'silent! UndotreeHide', 'silent! bdelete undotree_11 diffpanel_12']	"'silent! BufferGatorClose',
let g:startify_session_savevars 	=['g:startify_session_savevars', 'g:startify_session_savecmds', 'g:gitgutter_diff_base']
let g:startify_session_remove_lines =['setlocal scrollback=-1'] "some nvim terminal bug

let g:startify_files_number 							=15
let g:startify_change_to_dir          		=0    "this or below now seems to cd _every time_ a new file is opened = completely fucked
let g:startify_change_to_vcs_root 				=0 		"same as rooter
" let g:startify_use_env 										=1 		"shorten paths with vars. slows down start enough that it looks like shit and isnt worth it
"let g:startify_relative_path 							=1 		"useless because also get /User/name instead of just ~...
" let g:startify_update_oldfiles        		=1
" let g:startify_enable_unsafe 							=1 		"speed up start. breaks shit when paths removed or whatever :/
let g:startify_enable_special 						=0 		"hide info about empty buffer / quit
let g:startify_padding_left 							=1

"{{{3 HEADER
"{{{
" let g:startify_custom_header=[ '   █     ▕│\    ▁_                                             ',
"                               \'  ██   ▕│       _                                     ',
"                               \'  │  ██ ▕│  ▕│                                         ',
"                               \' ▕│  ▕██  ▕│  ▕│ ▕│▁▁  ▕▕              . ▕│     █´`  .    .  ',
"                               \' ▕│  ▕│██ ▕│  ▕│ ▕││   ▕▕             ▕  ▕│      ▕│ ▕ ▕▕  ',
"                               \' ▕│  ▕│ ██▕│  ▕│  ▁▁                 ▕ ▁         ▕│ ▕ ´`▕´`▕  ',
"                               \'  ▕│  ██│                                    ▕│             ',
"                               \'   ▕│   ██/                                                     ']
" let g:startify_custom_header=[ '          ▕                                     ',
"                               \'    █\   ▕│       __   ____                          ',
"                               \' ▕│   █\ ▕│  ▕│         █         ▁    ▁  ',
"                               \' ▕│  ▕ █\ ▕│  ▕│ ▕▁▁▁ ▕│   ▕││▕▜█         .. ▁ .. ',
"                               \' ▕│  ▕│ █\▕│  ▕│ ▕    ▕│   ▕││▕█ ´  ▕│▕│ ▕│▕│ ',
"                               \' ▕│  ▕│  █▕│  ▕│  ▁▁ ▁▁▁         ▕│▕│ ▕│    ▕│ ',
"                               \'    ▕│   █│                 ▕        \‾\          ',
"                               \'   ▕│    █                                     ']
" let g:startify_custom_header=[ '           \                                     ',
"                               \'    ██     \│       __   ____                          ',
"                               \' ▕│   ██    │  ▕│          █        ▁    ▁  ',
"                               \' ▕│  ▕   ██  \│  ▕│ ▕ ▁ ▕│   ▕││▕▜█     _    .. ▁ .. ',
"                               \' ▕│  ▕│    ██ │  ▕│ ▕  ̿ ̿ ▕│   ▕││▕█ ´  ▕│▕│ ▕│ ⃫▕│ ',
"                               \' ▕│  ▕│      ██ │  ▕│   ▁             ▕│▕│ ▕│    ▕│ ',
"                               \'    ▕│        ██         ̿      ̿ ̿    ▕        \‾\          ',
"                               \'   ▕│          ██           ⃫                          ']
"
" let g:startify_custom_header=[ '                                                    ',
"                               \'          ▕                                    ',
"                               \'   █   ▕│       __   ___                   ',
"                               \' ▕│  █ ▕│  ▕│       █   █             ',
"                               \' ▕│  ▕ █ ▕│  ▕│ ▕ ▁ ▕│    │██               ',
"                               \' ▕│  ▕│ █▕│  ▕│ ▕  ̿  ▕│    │██              ',
"                               \' ▕│  ▕│  █│  ▕│  ▁▁    █     ◢         ',
"                               \'    ▕│   █◥           ‾‾‾   ▜█ ██         ',
"                               \'   ▕│    █                                  ']
" let g:startify_custom_header=[ '                                                    ',
"                               \'          ▕                                    ',
"                               \'  ██    ▕│█     ___  ___                     ',
"                               \' ▕│  ███ ▕│██││         █   █          ',
"                               \' ▕│  ▕ ███ │██││▕│ ▁ ▕│    ▕│██             ',
"                               \' ▕│  ▕│  ███│██││▕│   ▕│    ▕│██  ◢◣  ◢     ',
"                               \' ▕│  ▕│    ██ │  ▁   ▁   █   ▜█ ██     ',
"                               \'    ▕│      █/      ‾    ‾                    ',
"                               \'   ▕│                                           ']
" let g:startify_custom_header=[ '                   ',                                   ',
"                               \'          ▕    ',                                  ',
"                               \'  ██    ▕│█   ',     ___  ___                    ',
"                               \' ▕│  ██   ▕│██││ ',           █   █         ',
"                               \' ▕│  ▕ █  ▕│██││ ',  ▕│ ▁ ▕│    ▕│██             ',
"                               \' ▕│  ▕│ █ ▕│██││ ',  ▕│   ▕│    ▕│██  ◢◣  ◢     ',
"                               \' ▕│  ▕│  █ │██││ ',    ▁   ▁   █   ▜█ ██     ',
"                               \'    ▕│   █/  ',       ‾    ‾‾                   ',
"                               \'   ▕│         ']                                  ']
" let g:startify_custom_header=[ '                                                     ',
"                               \'          ▕                                     ',
"                               \'  ██    ▕│█     ___  ___                      ',
"                               \' ▕│  ██   ▕│██││         █   █          ',
"                               \' ▕│  ▕ █  ▕│██││▕│ ▁ ▕│    ▕│██              ',
"                               \' ▕│  ▕│ █ ▕│██││▕│   ▕│    ▕│██  ◢◣  ◢      ',
"                               \' ▕│  ▕│  █ │██││  ▁   ▁   █   ▜█ ██      ',
"                               \'    ▕│   █/      ‾    ‾‾                    ',
"                               \'   ▕│                                         ']
" let g:startify_custom_header=[ '                                                      ',
"                               \'            ▕                                     ',
"                               \'   █      ▕│█     ___  ___                      ',
"                               \' ▕│  ██     ▕│██││         █   █          ',
"                               \' ▕│  ▕ █   ▕│██││▕│ ▁ ▕│    ▕│██              ',
"                               \' ▕│  ▕│  █ ▕│██││▕│   ▕│    ▕│██  ◢◣  ◢      ',
"                               \' ▕│  ▕│    █│██││  ▁   ▁   █   ▜█ ██      ',
"                               \'    ▕│      █/      ‾   ‾‾                    ',
"                               \'   ▕│                                           ']
"let g:startify_custom_header=[ '   _          __                      _                 ',
"                              \'          ▕│                                     ',
"                              \'▕██       ▕│ █      ___  ___                     ',
"                              \'▕│ █     ▕│ ███▕│          █   █         ',
"                              \'▕││  ██   ▕│ ███▕│ ▕│ ▁ ▕│    ▕│██             ',
"                              \'▕││  ▕│█ ▕│ ███▕│ ▕│   ▕│    ▕│██  ◢◣  ◢     ',
"                              \'▕││  ▕│  ██│ ███▕│   ▁   ▁   █   ▜█ ██     ',
"                              \'   ▕│     ██        ‾    ‾‾                   ',
"                              \'   ▕│      _                                     ']
""
" '                __      ',  
"\'            ▕│     ',  
"\' ▕_███       ▕│██    ',  
"\' ▕▕│███     ▕│████▕│ ',  
"\' ▕▕│ _███   ▕│████▕│ ',  
"\' ▕▕│  ▕│██ ▕│████▕│ ', 
"\' ▕▕│  ▕│  ██│████▕│ ',
"\'    ▕│     ████   ',
"\' 	 ▕│            '] \
"
"         ︵
"         ︶
" ▕ ▜ ▁
"                
"   
"  	    □ ■
" / \     ● ○ ◉ ◎ ◌ ◯◣ ◢   ◤ ◥  
" \_/     ◆ ◇ ◈         
"
" ‾  ⃫  𒅄    ⃒ ҃  ̿ 𐃆
"}}}
" its all absolutely fucked in kitty or part of it's not having tight-as char width, but more to it now all garbled jumping around...
" THIS for kitty strictly. looks like crap tho even there :/
if $KITTY_PID
let g:startify_custom_header=[ '   ___      ___                               ',
                              \'  ██    ▕ █               _______        ',
                              \' ▕││██   ▕│██  ____  ____               ',
                              \' ▕││ ██  ▕│███▕ ‾‾     ██ ██      ',
                              \' ▕││  ██ ▕│███▕▕│█  ▕│ █▕│ ██ █ ▕      ',
                              \' ▕││   ██▕│███▕▕│█  ▕│ █▕│ ███ ◢ ◣  ◢ ',
                              \' ▕││   │██│███▕ __      ███  ▜█ ██ ',
                              \'     ││█████   ‾‾‾   ‾‾‾  ██          ',
                              \'     ││ ███              _______       ',
                              \'    ‾‾‾‾   ‾‾‾‾                               ']
" let g:startify_custom_header=[ '     _       __                       _            ',
"                               \'  ██    ▕ █\                                ',
"                               \' ▕││██   ▕│██\         __  __                 ',
"                               \' ▕││ ██  ▕│███│|           █  █         ',
"                               \' ▕││  ██ ▕│███│▕ │ █ ▕│   █▕│ ██           ',
"                               \' ▕││   ██▕│███│▕ │   ▕│   █▕│ ██ ◢◣  ◢   ',
"                               \' ▕││   │██│███│   ▁        ██  ▜█ ██   ',
"                               \'   \  ││█████|    ‾     ‾                  ',
"                               \'      │ ███/                                 ',
"                               \'                                                ']
" elseif $TERM_PROGRAM =~? 'iterm|iTerm*'
else
let g:startify_custom_header=['     _           _                      _             ',
                             \'             ▕                                 ',
                             \'  ▕ ███       ▕│█     ___   ___                 ',
                             \'  ▕││███     ▕│███▕│         █   ██      ',
                             \'  ▕││  ███   ▕│███▕│▕│ ▁ ▕│    ▕│██          ',
                             \'  ▕││  ▕│███ ▕│███▕│▕│   ▕│    ▕│██  ◢◣  ◢  ',
                             \'  ▕││  ▕│  ███│███▕│  ▁▁  ▁   ██   ▜█ ██  ',
                             \'     ▕│    ████      ‾‾    ‾                 ',
                             \'     ▕│                                        ',
                             \'                 ‾                      ‾             ']
endif

" let g:startify_list_order 	=[ ['      '. AirlineStatusLineCWD()],  'dir',
" 															\['      MRU'],
" 															\ 											'files',
" 															\['      sessions'], 		'sessions',
" 															\ 											'bookmarks',
" 															\ 											'commands', ]
function! s:list_commits() "fix with timestamps etc
  let git = 'git -C ' . shellescape(getcwd())
  let commits = systemlist(git .' log --oneline | head -n10')
  let git = 'Gbrowse'. git[1:]
  return map(commits, '{"line": matchstr(v:val, "\\s\\zs.*"), "cmd": "'. git .
                      \' show ". matchstr(v:val, "^\\x\\+") }')
endfunction
function! s:list_files()
  " let files = systemlist('ls -l' . shellescape(getcwd()))
  " let files = systemlist('ls -l "' . getcwd() . '"') 
  let files = systemlist('realpath (ls "' . getcwd() . '")') 
  " let files = systemlist('gls -1 "' . getcwd() . '"') 
  let ls = 'nvim ' 
  return map(files, '{"line": matchstr(v:val, "\\s\\zs.*"), "cmd": "'. ls .
                     \' show ". matchstr(v:val, "^\\x\\+") }')
endfunction
let g:startify_lists = [
\ { 'type': 'dir',                         'header': ['      MRU '. getcwd()] },
\ { 'type': 'files',                       'header': ['      MRU all']        },
\ { 'type': function('s:list_files'),      'header': ['      Files'  ]        },
\ { 'type': function('s:list_commits'),    'header': ['      Commits']        },
\ { 'type': 'sessions',                    'header': ['      Sessions']       },
\ { 'type': 'bookmarks',                   'header': ['      Bookmarks']      },
\ { 'type': 'commands',                    'header': ['      Commands']       },
\ ]
" \ { 'type': systemlist('ls'),              'header': ['   files '   ]      },
" function! StartifyEntryFormat()
"     return 'WebDevIconsGetFileTypeSymbol(absolute_path) ." ". entry_path'
" endfunction

"{{{3 SKIPLIST AND TRANSFORM
let g:startify_skiplist 		=[
	\ 'plugged/.*/doc',
	\ 'plugged/*/README.md',
	\ "$VIMRUNTIME .'/doc'",
	\ escape(fnamemodify(resolve($VIMRUNTIME), ':p'), '\') .'doc',
	\ '*/doc/*.txt',
	\ $HOME .'/.vim/session/*',
	\ 'profile.log',
	\ '/usr/local/Cellar/neovim/*/share/nvim/runtime/doc',
	\ 'undo/*'
													\ ]

" function! s:shit(filename)
"   return fnamemodify(a:filename, ':p')
" endfunction
"
" let g:startify_transformations 	=[
" 	\ ['.*vimrc$', 'vimrc'],
"      													 \ ]
	" \ ['.*', function('s:shit')],
	" \ ['.*.config/fish/', 'fish/'],
"}}}

"{{{2 				CTRL-P
" let g:ctrlp_user_command											='ag --hidden --skip-vcs-ignores %s -l --nocolor -g ""' "Use ag in CtrlP for listing files. Lightning fast and respects .gitignore (**not always good... want libdeps and stuff accessible)
"keep around in case FZF gets cranky again...
let g:ctrlp_map                               ='<c-p>'
let g:ctrlp_user_command											='ag --hidden %s -l --nocolor -g ""' "Use ag in CtrlP for listing files. Lightning fast and respects .gitignore (**not always good... want libdeps and stuff accessible)
let g:ctrlp_show_hidden 											=1
let g:ctrlp_by_filename 											=0
let g:ctrlp_follow_symlinks 									=0
let g:ctrlp_default_input 										=0
let g:ctrlp_max_files 												=20000
let g:ctrlp_match_window ='bottom,order:btt,min:1,max:30,results:30' "results 0 == no limit
let g:ctrlp_working_path_mode 								='rw'
" let g:ctrlp_clear_cache_on_exit 							=0 										"share cache
let g:ctrlp_clear_cache_on_exit 							=1 										"is annoying bc _never_ auto updates ugh, so wipe I guess...
let g:ctrlp_cache_dir 												=$HOME.'/.cache/ctrlp'
let g:ctrlp_use_caching												=0			"ag is fast enough that CtrlP doesn't need to cache
let g:ctrlp_switch_buffer 										=0 										"disable autojumping to other panes 'Et'
let g:ctrlp_extensions=['dir', 'undo', 'line', 'changes', 'mixed', 'tag', 'buffertag'] ", 'quickfix', 'rtscript', 'bookmarkdir'
" let g:ctrlp_match_func                        ={'match': 'cpsm#CtrlPMatch'}
"{{{3 					PROMPT BINDINGS
let g:ctrlp_prompt_mappings = {
										\ 'PrtBS()':              ['<bs>', '<c-]>'],
										\ 'PrtSelectMove("j")':   ['<c-j>', '<down>'],
										\ 'PrtSelectMove("k")':   ['<c-k>', '<up>'],
										\ 'PrtSelectMove("t")':   ['<Home>', '<kHome>'],
										\ 'PrtSelectMove("b")':   ['<End>', '<kEnd>'],
										\ 'PrtSelectMove("u")':   ['<PageUp>', '<kPageUp>'],
										\ 'PrtSelectMove("d")':   ['<PageDown>', '<kPageDown>'],
										\ 'PrtHistory(-1)':       ['<c-n>'],
										\ 'PrtHistory(1)':        ['<c-p>'],
										\ 'AcceptSelection("e")': ['<cr>', '<2-LeftMouse>'],
										\ 'AcceptSelection("h")': ['<c-x>', '<c-cr>', '<c-s>'],
										\ 'AcceptSelection("t")': ['<c-t>'],
										\ 'AcceptSelection("v")': ['<c-v>', '<RightMouse>'],
										\ 'ToggleFocus()':        ['<s-tab>'],
										\ 'ToggleRegex()':        ['<c-r>'],
										\ 'ToggleByFname()':      ['<c-d>'],
										\ 'ToggleType(1)':        ['<c-f>', '<c-up>'],
										\ 'ToggleType(-1)':       ['<c-b>', '<c-down>'],
										\ 'PrtExpandDir()':       ['<tab>'],
										\ 'PrtInsert("c")':       ['<MiddleMouse>', '<insert>'],
										\ 'PrtInsert()':          ['<c-\>'],
										\ 'PrtClearCache()':      ['<F5>'],
										\ 'CreateNewFile()':      ['<M-n>'],
										\ 'MarkToOpen()':         ['<Space>'],
										\ 'OpenMulti()':          ['<c-o>', '<M-CR>'],
										\ 'PrtExit()':            ['<esc>', '<c-c>', '<c-g>'],
										\ 'PrtDeleteEnt()':       ['<M-x>'],
							\ }
											" 1 delete buffer
											" 2 etc
											"-4 marktoopen - good binding bc space is useless in ctrlp anyways (gets matched hard so only things remaining are files from Google\ Drive etc, lol)
											"}}}

" {{{2 				CLAP
let g:clap_enable_icon           =1     "use nerdfonts
" could have actual list for these so easy reuse same for rainbowparen etcetc
let g:clap_actual_hl_groups = [
          \ 'BruvboxPurpleNeutral',
          \ 'BruvboxGreenNeutral',
          \ 'BruvboxBlueNeutral',
          \ 'BruvboxYellowNeutral',
          \ 'BruvboxAquaNeutral',
          \ 'BruvboxOrangeSpecial',
          \ 'BruvboxFg4',
          \ 'BruvboxPurpleSign',
          \ 'BruvboxGreenSign',
          \ 'BruvboxOrangeSign',
          \ 'BruvboxBlueSign',
          \ 'BruvboxYellowSign']

augroup VimClapUser | autocmd!
  autocmd User ClapOnEnter   set winblend=15
  " autocmd User ClapOnExit    call YourFunction()
augroup END

function! GetColorFromHighlight(hi_group)   "extract from here tho, usable for lots of things.
	redir @a
	silent execute 'highlight ' . a:hi_group
  let @a = substitute(@a,
        \'.*ctermfg=\(\d*\).*guifg=\(#.\{6}\).*',
        \'[\1, "\2"]',
        \'g')
	return eval(@a)
endfunction

" let g:clap_fuzzy_match_hl_groups = map(copy(g:clap_actual_hl_groups), 'GetColorFromHighlight(v:val)')
" let g:clap_layout ={'width': '80%', 'height': '40%', 'row': '40%', 'col': '17%'}
let g:clap_layout ={'relative': 'editor'}

" {{{2 				FZF
let g:fzf_colors =
\ { 'fg':      ['fg', 'Normal'],
	\ 'bg':      ['bg', 'Normal'],
	\ 'hl':      ['fg', 'IncSearch'],
	\ 'fg+':     ['fg', 'CursorLine', 'CursorColumn', 'Normal'],
	\ 'bg+':     ['bg', 'CursorLine', 'CursorColumn'],
	\ 'hl+':     ['fg', 'Statement'],
	\ 'info':    ['fg', 'PreProc'],
	\ 'prompt':  ['fg', 'Conditional'],
	\ 'pointer': ['fg', 'Exception'],
	\ 'marker':  ['fg', 'Keyword'],
	\ 'spinner': ['fg', 'Label'],
	\ 'header':  ['fg', 'Comment']  } 	"match vim colorscheme...
" Enable per-command history. CTRL-N/CTRL-P next-hist/prev-hist instead of down/up.
" Else bind the keys to down and up in your $FZF_DEFAULT_OPTS
" let g:fzf_history_dir = '~/.local/share/fzf-history'
let g:fzf_buffers_jump           =0         "jump to existing window. would want like a sep keybind for this...
let g:fzf_commits_log_options ='--graph --color=always --format="%C(auto)%h%d %s %C(black)%C(bold)%cr"'

"{{{2 				 TAGBAR
let g:tagbar_width 											=28					"w:tol_sidebarWidth
let g:tagbar_zoomwidth 									=0 					"auto
let g:tagbar_sort 											=0
let g:tagbar_compact 										=1 					"hide 'press ? for help' etc
let g:tagbar_indent 										=0 					"dont indent contents of sections, just wastes space
let g:tagbar_singleclick 								=1 					"one click to jump
let g:tagbar_autoshowtag 								=0 					"auto open folds if needed to show current tag
let g:tagbar_autopreview 								=0 					"auto preview tag under cursor.
" let g:tagbar_autoclose									=1 					"auto close window on tag select
let g:tagbar_iconchars 									=['▸ ', '▾ ']
let g:tagbar_previewwin_pos 						='aboveleft'
let g:tagbar_silent											=1

"{{{2 				 UNDOTREE
let g:undotree_SplitWidth											=20 "w:tol_sidebarWidth
let g:undotree_DiffpanelHeight 								=10
let g:undotree_TreeNodeShape 									='' "''  "'▮' '∞'
" signs:
" UndotreeAdd
" UndotreeChg
" UndotreeDel
" UndotreeDelEnd
" change these in undotree-code to something nicer....


let g:undotree_RelativeTimestamp 							=1
let g:undotree_ShortIndicators 								=1
let g:undotree_WindowLayout 									=2
let g:undotree_HelpLine												=0
" let g:undotree_HighlightSyntaxAdd 						=DiffAdd
let g:undotree_HighlightSyntaxChange   				='UndotreeChange'
"LastChangedLine "DiffChange

"{{{2 				 GITGUTTER
let g:gitgutter_override_sign_column_highlight 	=0 	"stupid asshole defaults
" let g:gitgutter_eager 									=0 					"check how affects perf
" let g:gitgutter_realtime 								=0
let g:gitgutter_map_keys 								=1
let g:gitgutter_sign_added 							='✚'
" let g:gitgutter_sign_modified 					='' " my fav but no go atm alignment issues...'✹'
let g:gitgutter_sign_modified 					='✹' " my fav but no go atm alignment issues...'✹'
let g:gitgutter_sign_removed 						=''  
let g:gitgutter_sign_modified_removed 	=g:bruvbox_glyph.sign_changed_deleted  "'✗'
" highlight! link GitGutterChangeDelete 	GruvboxYellowSign
let g:gitgutter_max_signs 							=1750 			"default 500. why do I hit that max when only got like 100 changes tho?
" but mostly, why does it disable and not just cap? lol
let g:gitgutter_log                     =0          "massive-ass file goes straight in plugged dir lols
let g:gitgutter_grep_command            ='rg'

"{{{2 				 MULTIPLE CURSORS
let g:multi_cursor_insert_maps 					={',':1} 		"leader shit in insert mode
let g:multi_cursor_exit_from_insert_mode=0 					"dont instaquit
let g:multi_cursor_exit_from_visual_mode=0


"{{{2 				 SNEAK
let g:sneak#use_ic_scs  =1    "respect smartcase etc
let g:sneak#s_next      =1    "just mash s to navigate further...
" let g:sneak#label				=1		"easymotion style

"{{{2 				 ASSORTED RANDOM
" let g:rooter_use_lcd =1 														"only auto change cwd local to window
"rm default source .vimrc files in local _or any parent dir _, causing issues in home folder...
let g:local_vimrc = {'names':['.localvimrc'],'hash_fun':'LVRHashOfFile'}
let g:auto_save_silent 										=1  " do not display the auto-save notification
let g:auto_save_events 										=['InsertLeave', 'CursorHold']

let g:org_aggressive_conceal              =1 "hide ze markup
let g:org_heading_shade_leading_stars     =0
let g:org_todo_keywords                   =['TODO', 'FIX', 'XXX', '|', 'DONE']
let g:org_indent                          =1

let g:EasyMotion_smartcase 								=1
let g:EasyMotion_startofline 							=0 " keep cursor column when JK motion

let g:sexp_enable_insert_mode_mappings		=0

let g:paredit_mode												=0
let g:clj_fmt_autosave 										=0
let g:parinfer_preview_cursor_scope       =0


let g:AutoPairsMultilineClose 						=0
" let g:AutoPairsMapCR 											=1 		"manual mapping so works with neosnippets/deoplete etc
let g:AutoPairsMapBS 											=1

let g:AbsoluteNumberWhenOpening 					=0
let g:UseNumberToggleTrigger              =0    "lol @ taking over <C-n> for this shit

let g:sayonara_filetypes = {
		\ 'nerdtree': 'NERDTreeClose',
		\ 'undotree': 'UndotreeHide',
		\ 'tagbar':		'TagbarClose',
		\ }

"{{{2 				 SEMANTIC HL OVERRIDES
let g:semanticBlacklistOverride={
\ 'lua': [
\   'function', 'hs', 'local', 'require', 'pairs',
\   'while', 'for', 'if', 'else', 'elseif',  'then', 'end', 'return',
\   'not', 'print', 'self', 'do', 'type', 'assert', 'in',	'or', 'get'
\  ],
\ 'vim': [
\ 	'set', 	'let', 	'Plug',	'augroup', 	'autocmd',	'highlight',
\ 	'function', 'endfunc', 'return', 'if',	'else',	'endif', 'for',	'endfor',
\ 	'execute','call','run','iun','redir','put','setfiletype',
\ 	'source',	'echo',	'in',	'syntax',	'filetype',	'has', 'or','enable','colorscheme',
\ 	'END',
\  ] }
"}}}
"{{{           RAINBOW
function! SetupRainbowParensHighlights()
  " ban orange and red since ue that for syntax
  hi! link rainbowParensShell24   BruvboxFgHard
  hi! link rainbowParensShell23   BruvboxPurpleNeutral
  hi! link rainbowParensShell22   BruvboxGreenNeutral
  hi! link rainbowParensShell21   BruvboxBlueNeutral
  hi! link rainbowParensShell20   BruvboxYellowNeutral
  hi! link rainbowParensShell19   BruvboxAquaNeutral
  hi! link rainbowParensShell18   BruvboxOrangeSpecial
  hi! link rainbowParensShell17   BruvboxFg4
  hi! link rainbowParensShell16   BruvboxPurpleSign
  hi! link rainbowParensShell15   BruvboxGreenSign
  hi! link rainbowParensShell14   BruvboxBlueSign
  hi! link rainbowParensShell13   BruvboxYellowSign
  hi! link rainbowParensShell12   BruvboxAquaSign
  hi! link rainbowParensShell11   BruvboxOrangeSign
  hi! link rainbowParensShell10   BruvboxFgSign
  hi! link rainbowParensShell9    BruvboxPurpleSpecial
  hi! link rainbowParensShell8    BruvboxGreenSpecial
  hi! link rainbowParensShell7    BruvboxBlueSpecial
  hi! link rainbowParensShell6    BruvboxYellowSpecial
  hi! link rainbowParensShell5    BruvboxAquaSpecial
  hi! link rainbowParensShell4    BruvboxOrangeSpecial
  hi! link rainbowParensShell3    BruvboxFg
  hi! link rainbowParensShell2    BruvboxPurple
  hi! link rainbowParensShell1    BruvboxGreen
endfunction
" let g:rainbow#pairs = [['(', ')'], ['[', ']'], ['{', '}'], ['<', '>']] "sadly way too fucking stupid to handle <> prop. fork!
let g:rainbow#pairs = [['(', ')'], ['[', ']'], ['{', '}']]
let g:rainbow#auto = 1
let g:rainbow#max_level =24
" let g:rainbow_guifgs=['#d2845d', 'White', '#bdae93', '#a89984', '#dabd7a', '#6e916e', '#af8589', '#80a0b3', '#8b8c63', '#60906a', '#919535', '#ca782b', '#528895', '#a0a172', '#fdfbe8', '#dccca9']
" let g:rainbow_conf={'guifgs': ['#d65d0e', '#cc241d', '#b16286', '#458588']}
let g:rainbow#blacklist = ['vim', 'NERD_Tree_*', '#hex']
"}}}
"{{{2 				 HEXOKINASE
" let g:Hexokinase_ftEnabled            =[]           "dont run by default (slows down session restore etc)
let g:Hexokinase_virtualText          ='■■■■'
" let g:Hexokinase_optInPatterns = [
"       \ 'full_hex', 'triple_hex',
"       \ 'rgb', 'rgba',
"       \ 'hsl', 'hsla',
"       \ ]
      " \ 'colour_names' ] "argh just fucking loathe default palette
" let g:Hexokinase_palettes       = [expand($HOME).'/.config/palette/box/box-hexokinase.json']
let g:Hexokinase_refreshEvents    =['BufWrite', 'BufRead', 'TextChanged', 'TextChangedI']
let g:Hexokinase_optOutPatterns   =[ 'colour_names' ] "if can sort own palette...

let g:Hexokinase_checkBoundary    =1    "prob want this tho
let g:Hexokinase_highlighters     =[ 'virtual', 'foreground' ]

" set up cmd or bind for real-time mode where 
" let g:Hexokinase_refreshEvents =['BufWrite', 'BufCreate', 'TextChanged', 'InsertLeave']
" let g:colorizer_custom_colors = {
" 			\ 'blue': ''
" 			\}
" 			^ map em to bruvbox. actually, just do it within bruvbox...
"{{{2           TAGS
let g:gutentags_dont_load              =1
let g:gutentags_enabled                =0
" let g:gutentags_ctags_tagfile         =
let g:gutentags_cache_dir              =$XDG_CACHE_HOME.'/ctags'
let g:gutentags_ctags_exclude=['.cache/', '*.cljs.cache.json', '*.cljc.cache.json', '*clj-kondo*', '*ccls*']
if executable('rg')
  let g:gutentags_file_list_command = 'rg --files' "ignore hidden and gitignore etc
endif
"get a 150mb 870k line tags file of mostly .cache.json garbage in cljs proj...should help?

"{{{2           CLOJURE
let g:fireplace_pprint_fn='cider.nrepl.middleware.pprint/puget-pprint'
" let g:fireplace_pprint_fn='clojure.pprint/pprint'
let g:acid_no_default_keymappings         =1

"}}}
" Find files using Telescope command-line sugar.
nnoremap <leader>ff <cmd>Telescope find_files<cr>
nnoremap <leader>fg <cmd>Telescope live_grep<cr>
nnoremap <leader>fb <cmd>Telescope buffers<cr>
nnoremap <leader>fh <cmd>Telescope help_tags<cr>


"{{{1   			ALL-TEXT VISUAL GUI CLI-INTERFACE tooey
" let g:loaded_matchparen               =0 "disable matchparens, see if helps performance...
"{{{2 				 syntax specific settings
let c_comment_strings									=1 		"highlight strings inside C comments.
let c_no_bracket_error								=1
" let c_curly_error											=1 		"highlight missing closing braces
let c_no_curly_error                  =1
let g:cpp_class_scope_highlight       =1
let g:cpp_member_variable_highlight   =1
let g:cpp_class_decl_highlight        =1
let g:cpp_posix_standard              =1

" let g:clojure_fold										=1 		"might not work with rainbow-parentheses
let g:clojure_align_multiline_strings =1
let g:clojure_align_subforms					=1
let g:clojure_syntax_keywords ={
    \ 'clojureMacro': ["defproject", "defcustom", "deftest"],
    \ 'clojureFunc': ["string/join", "string/replace"]
    \ }
let g:clj_refactor_prune_ns_form      =0    "leave ns alonnee

let python_highlight_all							=1 		"enable all extra python syntax highlighting
"}}}

"{{{2 				 HIGHLIGHT GROUPS

if has('nvim')
	highlight! Normal cterm=None ctermfg=None ctermbg=None gui=None guifg=None guibg=None
  " fg/bg none means tmux fg gets to ctrl/work it w focusevents. also something performance earlier?
endif

highlight! FoldOpenedMarker 	         			guifg=#076678 	guibg=#3c3836
highlight foldHelp 												ctermfg=238 		ctermbg=110
highlight foldHelp 													guifg=#7777bb 	guibg=#6488bb 	"guifg=#444444 	guibg=#607eb3
highlight! link FoldedUnderline Folded
highlight FoldedUnderline 		gui=underline

highlight vimrcHashSep   	ctermfg=White			guifg=White

" augroup ModeChange | autocmd!
" 	autocmd InsertEnter * 	hi CursorLine gui=underline,bold  | hi! link CursorLineNr BruvboxRedSign | hi! link VertSplit BruvboxInsertModeColor
" 	autocmd InsertLeave * 	hi CursorLine gui=None            | hi! link CursorLineNr BruvboxCursorLineNr | hi! link VertSplit BruvboxNormalModeColor
" 	" autocmd InsertEnter *   "set timeoutlen like, super short for insert mode. Then can have a bunch of leader etc shit, and all kinds of other stuff, that doesnt delay shown output from typing, but shit still working! As long as key sequence is esoteric enough not to actually be typed otherwise.
" augroup END

" syntax match OverLength /\%81v.\+/
" highlight OverLength ctermbg=133 ctermfg=254 cterm=bold guibg=#592929

" syntax match nonascii "[^\x00-\x7F]" containedin=cComment,vimLineComment "some example

highlight! link FugitiveblameNotCommittedYet  BruvboxBg3
highlight! link FugitiveblameUncommitted      BruvboxbgHard
"}}}

"{{{2 				 PER FILETYPE AUTOCMDS

function! SetupFishAutocmds() abort
  au TextChangedI <buffer>  <C-o>:FishIndent<CR>
  au TextChanged  <buffer>  :FishIndent<CR>
endfunction

augroup SyntaxAutocmds | autocmd!
autocmd FileType 	java 					    setlocal omnifunc=javacomplete#Complete
autocmd FileType  java              setlocal makeprg=javac\ % errorformat=%A%f:%l:\ %m,%-Z%p^,%-C%.%#
autocmd FileType 	lisp,clojure,cpp,fennel 	RainbowParentheses
autocmd Syntax 	  clojure,cpp 	    RainbowParentheses
autocmd Syntax 	  clojure,cpp,fennel silent call SetupRainbowParensHighlights() "works if no orig cmd like above?
" autocmd Syntax    *                 silent lua vim.treesitter.start()
" autocmd Syntax 	   *                silent call SetupRainbowParensHighlights() "works if no orig cmd like above?
" autocmd BufReadPost project.clj,profiles.clj    ALEDisableBuffer
" autocmd FileType clojure,cpp       	let w:matchhash		=matchadd('vimrcHashSep', '#')
" autocmd FileType clojure           	let w:matchdash		=matchadd('clojureDash', '-')
" autocmd FileType 	clojure 	        let g:parinfer_mode = "off"
autocmd FileType  clojure		        let b:AutoPairs={'(':')','[':']','{':'}','"':'"'}
autocmd BufReadPost /tmp*clj        set bufhidden=delete
" ^ to chuck preview :mess etc?
" autocmd BufReadPost *               if line('$') > 2000 | exe 'NoMatchParen' | endif

autocmd FileType  help              let &colorcolumn=join(range(80,120),',')

" autocmd BufNewFile,BufRead *.py		setlocal tabstop=4 softtabstop=4 shiftwidth=4 textwidth=79 | let &colorcolumn=join(range(80,200),',')
" autocmd BufNewFile,BufRead *.py		  setlocal softtabstop=2 shiftwidth=2 textwidth=79 | let &colorcolumn=join(range(80,240),',')
" autocmd BufNewFile  *		            setlocal softtabstop=2 shiftwidth=2 textwidth=79
autocmd BufRead *.py		            setlocal softtabstop=2 shiftwidth=2 textwidth=79 | let &colorcolumn=join(range(80,240),',')

autocmd BufNewFile,BufRead *.fish 	set filetype=fish "| silent call SetupFishAutocmds() yeah, no. doesnt even work anyways.
" autocmd FileType fish  nested       au TextChangedI   <C-o>:FishIndent<CR>
" autocmd FileType fish  nested       au TextChanged    :FishIndent<CR>
" autocmd FileType	fish			compiler fish | setlocal foldmethod=expr
"
autocmd BufNewFile,BufRead *.tmux 	set filetype=tmux 			 "ffs?

" autocmd BufNewFile,BufRead 	*.applescript 	set filetype 	=applescript "gets loaded as sh?? below same, wtf?
" autocmd BufRead            *.scpt 	%!osadecompile | set ft=applescript
" autocmd BufWritePost       *.scpt   !osacompile

" autocmd FileType fish,lua,python,ruby,go,sh,javascript    IndentGuidesEnable

autocmd FileType vim,lua		        set foldmethod=marker "| set foldcolumn=1
autocmd Filetype vim				        let b:AutoPairs={'(':')','[':']','{':'}',"'":"'",'`':'`','<':'>'} "fix comment behavior, pair <>
autocmd FileType html		            setlocal foldmethod=syntax
autocmd FileType css,html		        setlocal tabstop=2 softtabstop=2 shiftwidth=2 

autocmd FileType vim           	    if !get(w:, 'loaded_matchadds_vim', 0)	| call SetupMatchaddsVim()	| endif
" autocmd FileType cpp                set path +=**,/usr/include/c++/**,src/**
autocmd FileType cpp                set path +=/usr/include/c++/**,src/**,lib/**
" autocmd FileType cpp                setlocal makeprg=ninja\ -C\ build\ %
autocmd FileType cpp                setlocal makeprg=ninja\ -C\ build
" only for idf etc...
autocmd FileType cpp,c,java         setlocal commentstring=//\ %s
" autocmd Filetype cpp,c,objc,rust		let b:AutoPairs={'(':')','[':']','{':'}',"'":"'",'"':'"','<':'>'} "fix <templates>
" autocmd Filetype cpp,c,objc,rust		let b:AutoPairs={'(':')','[':']','{':'}',"'":"'",'"':'"'} "fix <templates>
" autocmd Filetype cpp,rust		        let b:AutoPairs = extend(g:AutoPairs, {'<':'>'})
" autocmd Filetype cpp,rust		        set matchpairs+=<:>   "would be good if it knew when to and when not haha
" autocmd FileType cpp                CompileDbPathIfExists compile_commands.json
" autocmd BufReadPost *.cpp,*.h       let g:ale_gcc_executable='xtensa-lx106-elf-gcc'
"only for platformio tho...local vimrc?
autocmd FileType cpp                set keywordprg=:Man 
" autocmd FileType cpp                setl iskeyword+=:,~
" annoying how : fucks w highlight, but yeah...


" setl keywordprg=:Cppman                                  
" autocmd FileType cpp                set iskeyword="a-z,A-Z,48-57,_,.,-,>"

augroup END "}}}2
"{{{2					 SETUP THE CUSTOM MATCHADDS
function! SetupMatchaddsFolds() abort
	" let w:matchfoldlevel		=matchadd('BruvboxRedSign', '+---')
	let w:matchdashes				=matchadd('Folded', '----------') 	"regular dash
	let w:matchunderscore 	=matchadd('Folded', '__________') 	"regular underscore
	let w:matchunderscore2	=matchadd('Folded', '⸏⸏⸏⸏⸏⸏⸏⸏⸏⸏⸏⸏⸏⸏⸏⸏⸏⸏⸏⸏⸏⸏⸏⸏⸏⸏⸏⸏⸏⸏⸏⸏⸏⸏⸏⸏⸏⸏⸏ ') "weird spacing so 19 chars + 1 space = same len
	let w:matchupperscore		=matchadd('Folded', ' ̅ ̅ ̅ ̅ ̅ ̅ ̅ ̅ ̅ ̅')		"combining overline 0x305
	let w:matchopenfolds		=matchadd('Folded', '{\d\s*.*.*') 	"opened folds same HL style as closed when got digit like { {{2
	let w:matchleftbraces		=matchadd('FoldOpenedMarker', '{{{')
	let w:matchrightbraces	=matchadd('foldOpenedMarker', '}}}')

	let w:loaded_matchadds_folds =1
endfunction

function! SetupMatchaddsVim() abort
	let w:matchmapComment		=matchadd('Comment', '|\s*".*')	"HL post-pipe comments in vimrc - essential for this file...
  let w:matchhash		=matchadd('vimrcHashSep', '#')

  call SetupMatchaddsFolds() "disabled to see if helps atrocous enormo-vimrc perf but not really, 

	let w:loaded_matchadds_vim =1
endfunction

"}}
"}}}

" {{{1 				COMPLETION STUFF

let g:python3_host_prog 										='python3'

" luafile $HOME/.vim/.ln/iron-config.lua
"iron repl config, broken import...
let g:iron_repl_open_cmd ='topleft 70vsplit'
augroup ironmapping | autocmd!
    autocmd Filetype python nmap <buffer> cp <Plug>(iron-send-motion)
    autocmd Filetype python nmap <buffer> cpp <Plug>(iron-send-motion)<Plug>(textobj-line-a)
    " or fix textobj-line or yeah
    " autocmd Filetype python vmap <buffer> <localleader>t <Plug>(iron-send-motion)
    " autocmd Filetype python nmap <buffer> <localleader>p <Plug>(iron-repeat-cmd)
augroup END

"{{{2 			 	 COC
let g:coc_default_semantic_highlight_groups =1
let g:coc_global_extensions =[
      \"coc-cmake", "coc-css", "coc-html-css-support", "coc-marketplace",
      \"coc-snippets", "coc-syntax", "coc-tag", "coc-vimlsp", "coc-yank", "coc-json"]

" nmap <silent><Leader>gd <Plug>(coc-definition)
" nmap <silent><Leader>gc <Plug>(coc-declaration)
" nmap gr                 <Plug>(coc-references)| "very nice, bit laggy. shows proper auto preview for each occurance
" nmap <Leader>gr                 <Plug>(coc-references)| "very nice, bit laggy. shows proper auto preview for each occurance
" nmap <silent> gy        <Plug>(coc-type-definition)
" nmap <silent> gi        <Plug>(coc-implementation)
" nmap ,mv                <Plug>(coc-rename)|      "real good with clojure-lsp
" " nnoremap <silent> gh    :call CocAction('doHover')<CR>
" nnoremap <silent> gh    :call CocActionAsync('doHover')<CR>
" " command! -nargs=0 Format :call CocAction('format')
" vmap <leader>gq <Plug>(coc-format-selected)
" nmap <leader>gc <Plug>(coc-codelens-action)
" nmap <leader>qf <Plug>(coc-fix-current)
" nmap <leader>rf <Plug>(coc-refactor)
" nmap <leader>gi <Plug>(coc-implementation)

" nmap <silent> <Leader>: <Plug>(coc-floatinput-command)
" nmap <silent> <Leader>c: <Plug>(coc-floatinput-coc-command)
" <Plug>(coc-funcobj-i)			*n_coc-funcobj-i* *v_coc-funcobj-i*
" 			" Select inside function, mapped to `if` by default.
" <Plug>(coc-funcobj-a)			*n_coc-funcobj-a* *v_coc-funcobj-a*
" 			" Select current function, mapped to `af` by default.
      " ^ so conflict w clj form. but nice.
" these all need to be wrapped around something checking that Coc is loaded...
" function! CocUserInit() abort "not sure what to hook on?
  " augroup CocAu | au!
  " " autocmd CursorHold * silent call CocActionAsync('highlight')
  " autocmd CursorHoldI * silent call CocActionAsync('showSignatureHelp')
  " " autocmd CursorHold  * silent call CocActionAsync('doHover')
  " autocmd User CocJumpPlaceholder call CocActionAsync('showSignatureHelp')
  
		" " For example, to disable auto preview of location list, use:
  " " autocmd User CocLocationsChange CocList --normal location
  " augroup END
" endfunction

" function! CocAutoHover()
"   if !get(g:, 'coc_hovering', 0)
"     let g:coc_hovering = 1
"     autocmd! CocAu CursorMoved * silent call CocActionAsync('doHover')
"     " autocmd! CocAu CursorMoved * silent call CocAction('doHover')
"   else
"     autocmd! CocAu CursorMoved *
"     unlet g:coc_hovering
"   endif
" endfunction
" nnoremap <silent><Leader>gh   :call CocAutoHover()<CR>
hi link CocHighlightText    BruvboxRedSign 
hi link CocHighlightRead    BruvboxGreenSign
hi link CocHighlightWrite   BruvboxBlueSign
hi link CocErrorVirtualText       BruvboxRedSignFaded
hi link CocWarningVirtualText     BruvboxYellowSignFaded
hi link CocInfoVirtualText        BruvboxBlueSignFaded
hi link CocMenuSel          CursorLineInvert

" call CocUserInit()
" let g:coc_enable_locationlist = 1

" inoremap <silent><expr> <c-space> coc#refresh()

" nmap <silent> <Leader>gdi <Plug>(coc-diagnostic-info)
" nmap <silent> <Leader>,k <Plug>(coc-diagnostic-prev)
" nmap <silent> <Leader>,j <Plug>(coc-diagnostic-next)
" nmap <silent> <Leader>ck :CocPrev<CR>
" nmap <silent> <Leader>cj :CocNext<CR>
" nnoremap <silent> <Leader>k :call <SID>show_documentation()<CR>| "should be other way around, first check theres an LS for file...

" function! s:show_documentation()
"   if &filetype == 'vim'
"     execute 'h '.expand('<cword>')
"   elseif &filetype == 'cpp'
"     execute 'Cppman '.expand('<cword>')
"   else
"     call CocAction('doHover')
"   endif
" endfunction

function! Expand(exp) abort
    let l:result = expand(a:exp)
    return l:result ==# '' ? '' : 'file://' . l:result
endfunction

" function! CocClojureCommand(command)
"   let l:arguments = [Expand('%:p'), line('.') - 1, col('.') - 1]
"   if a:command == 'move-to-let' || a:command == 'introduce-let' || a:command == 'extract-function'
"     let l:arguments += [input('Name: ')]
"   endif
"   call CocRequest('clojure-lsp', 'workspace/executeCommand', {'command':  a:command, 'arguments': l:arguments})
" endfunction
" nnoremap <silent> crcc       :call CocClojureCommand('cycle-coll')<CR>
" nnoremap <silent> crcp       :call CocClojureCommand('cycle-privacy')<CR>
" nnoremap <silent> crth       :call CocClojureCommand('thread-first')<CR>
" nnoremap <silent> crtf       :call CocClojureCommand('thread-first-all')<CR>
" nnoremap <silent> crtt       :call CocClojureCommand('thread-last')<CR>
" nnoremap <silent> crtl       :call CocClojureCommand('thread-last-all')<CR>
" nnoremap <silent> cruw       :call CocClojureCommand('unwind-thread')<CR>       
" nnoremap <silent> crua       :call CocClojureCommand('unwind-all')<CR>
" nnoremap <silent> cref       :call CocClojureCommand('extract-function')<CR>
" nnoremap <silent> crml       :call CocClojureCommand('move-to-let')<CR>
" nnoremap <silent> cril       :call CocClojureCommand('introduce-let')<CR>
" nnoremap <silent> crel       :call CocClojureCommand('expand-let')<CR>|     "move let "up" one level
" nnoremap <silent> cris       :call CocClojureCommand('inline-symbol')<CR>|  "opposite move to let
" nnoremap <silent> cram       :call CocClojureCommand('add-missing-libspec')<CR> 
" " nnoremap <silent> crcn :call CocClojureCommand('clean-ns')<CR>|     "not yet in lsp...           

" " not sure what these do...
" vmap <Leader>a      <Plug>(coc-codeaction-selected)| " o pending codeAction on selected region, ex: `<leader>aap` for current paragraph
" nmap <Leader>ca     <Plug>(coc-codeaction-selected)| "
" nmap <Leader>cca    <Plug>(coc-codeaction)| " codeAction on current line
" nmap <Leader>cf     <Plug>(coc-fix-current)| " autofix problem on current line

" nnoremap <silent> <Leader>ccd   :CocDiagnostics<CR>:set wrap!<CR>:resize +2<CR>
" nnoremap <silent> <Leader>cld   :<C-u>CocList diagnostics<cr>
" nnoremap <silent> <Leader>clm   :<C-u>CocList marketplace<cr>
" nnoremap <silent> <Leader>cle   :<C-u>CocList extensions<cr> |" Manage extensions
" nnoremap <silent> <Leader>clc   :<C-u>CocList commands<cr> |  " Show commands
" nnoremap <silent> <Leader>clo   :<C-u>CocList outline<cr> |   " Find symbol of current document
" nnoremap <silent> <Leader>cls   :<C-u>CocList -I symbols<cr> |" Search workspace symbols
" nnoremap <silent> <Leader>clr   :<C-u>CocListResume<CR> |     " Resume latest coc list

"something about browsing code from packaged jars...
" autocmd BufReadCmd,FileReadCmd,SourceCmd jar:file://* call s:LoadClojureContent(expand("<amatch>"))
"  function! s:LoadClojureContent(uri)
"   setfiletype clojure
"   let content = CocRequest('clojure-lsp', 'clojure/dependencyContents', {'uri': a:uri})
"   call setline(1, split(content, "\n"))
"   setl nomodified
"   setl readonly
" endfunction

" config stash, cant be bothered with it atm...
    ""clojure-lsp": {
    "  "command": "bash",
    "  "args": ["-c", "clojure-lsp"],
    "  "filetypes": ["clojure"],
    "  "rootPatterns": ["project.clj"],
    "  "additionalSchemes": ["jar", "zipfile"],
    "  "trace.server": "verbose",
    "  "initializationOptions": {
    "  }
    "}

"{{{2 			  	DEOPLETE

function! DeopleteInit()
  if !get(g:, 'loaded_deoplete', 0) || get(g:, 'configured_deoplete', 0) | return | endif

  " call deoplete#enable_logging('DEBUG', '~/.cache/nvim/deoplete.log')
  " call deoplete#custom#set('jedi', 'debug_enabled', 1)

  call deoplete#custom#option({
        \ 'enable_at_startup': 1,
        \ 'auto_complete_delay': 0,
        \ 'enable_refresh_always': v:true,
        \ 'auto_refresh_delay': 100,
        \ 'cache_limit_size': 2000000,
        \ 'smart_case': v:true,
        \ 'num_processes': 8,
        \ 'on_insert_enter': v:false,
        \ 'skip_multibyte': v:true,
  \ }) "disable on_insert_enter maybe speed up that?

  call deoplete#custom#source('_', 'min_pattern_length', 2)	"2 is default. 1 convenient but also uhm, inconvenient
  call deoplete#custom#source('_', 'max_abbr_width', 100)
  call deoplete#custom#source('_', 'max_menu_width', 140)

  " call deoplete#custom#source('file', '', 140)

  " call deoplete#custom#source('clang', 'flags', '--std=c++11')
  " call deoplete#custom#source('clang', 'autofill_neomake', 1)
  " call deoplete#custom#source('clang', 'std', {'c': 'c11', 'cpp': 'c++11', 'objc': 'c11', 'objcpp': 'c++1z'})
  " call deoplete#custom#source('clang', 'libclang_path', '/Library/Developer/CommandLineTools/usr/lib/libclang.dylib')   "for deoplete-clang (non-2)
  " XXX QUESTION WAIT HUH dont i want to use llvm brew head clang?  /usr/local/opt/llvm/lib
  " call deoplete#custom#source('clang', 'clang_header', '/Library/Developer/CommandLineTools/usr/lib/clang')

  call deoplete#custom#source('jedi', 'show_docstring',	0)	"in preview window. flashes too much and hidden by menu :/

  call deoplete#custom#option('keyword_patterns', {
        \ 'clojure': '[\w!$%&*+/:<=>?@\^_~\-\.#]*',
        \})
  
  call deoplete#custom#var('omni', 'input_patterns', {
        \ 'lua': '\w+|[^. *\t][.:]\w*',
        \})

  call deoplete#custom#source('buffer',        'mark', 'ℬ')
  call deoplete#custom#source('tag',           'mark', '')
  call deoplete#custom#source('file',          'mark', '')	"./
  call deoplete#custom#source('omni',          'mark', '')
  call deoplete#custom#source('ternjs',        'mark', '')
  call deoplete#custom#source('jedi',          'mark', '')
  call deoplete#custom#source('vim',           'mark', '')
  call deoplete#custom#source('neosnippet',    'mark', '')
  call deoplete#custom#source('around',        'mark', '') "subsources: A=above cursor, B=below, C=:changes
  call deoplete#custom#source('syntax',        'mark', '♯')
  call deoplete#custom#source('webcomplete',   'mark', '')
  call deoplete#custom#source('tmux-complete', 'mark', 'tmux')
  call deoplete#custom#source('LC',            'mark', '')
  " default is 100...
  call deoplete#custom#source('vim',           'rank', 230)
  call deoplete#custom#source('jedi',          'rank', 230)
  call deoplete#custom#source('ternjs',        'rank', 230)
  call deoplete#custom#source('async-clj',     'rank', 230)
  call deoplete#custom#source('CLJ',					 'rank', 230)
  call deoplete#custom#source('omni',          'rank', 98)
  call deoplete#custom#source('tag',           'rank', 102)
  call deoplete#custom#source('around',        'rank', 98)
  call deoplete#custom#source('member',        'rank', 97)
  call deoplete#custom#source('file',          'rank', 96)
  call deoplete#custom#source('file_include',  'rank', 95)
  call deoplete#custom#source('neosnippet',    'rank', 95)
  call deoplete#custom#source('webcomplete',   'rank', 94)
  call deoplete#custom#source('buffer',        'rank', 93)
  call deoplete#custom#source('tmux-complete', 'rank', 90)
  call deoplete#custom#source('syntax',        'rank', 92)
  call deoplete#custom#source('dictionary',    'rank', 10)

  call deoplete#custom#source('jedi',          'show_docstring', 0)

	let l:m = ['matcher_length', 'matcher_full_fuzzy'] ", 'matcher_head']    default: length, fuzzy    XXX: test full_fuzzy vs fuzzy...
	let l:s = ['sorter_rank']   ", 'sorter_word']                 "default: rank
	" let l:c = ['converter_remove_overlap', 'converter_auto_delimiter', 'converter_auto_paren',
	let l:c = ['converter_remove_overlap', 'converter_remove_paren', 'converter_auto_paren', 'converter_auto_delimiter']
	" \ 'converter_truncate_abbr', 'converter_truncate_menu']   "default remove_overlap, truncate_abbr, truncate_menu
	call deoplete#custom#source('_', 'matchers',   l:m)
	call deoplete#custom#source('_', 'sorters',    l:s)
	call deoplete#custom#source('_', 'converters', l:c)
  " cpsm match+sort
  " call deoplete#custom#source('_', 'matchers', ['matcher_cpsm'])
  " call deoplete#custom#source('_', 'sorters', [])

  let g:configured_deoplete=1
  call DeopleteEnable()
  " call deoplete#enable()
endfunction

function! DeopleteEnable()
  if !get(g:, 'loaded_deoplete', 0) | return | endif
  if get(g:, 'deoplete_has_been_enabled', 0) | return | endif
  silent call deoplete#enable()
  let g:deoplete_has_been_enabled = 1
endfunction

function! g:Multiple_cursors_before()
  " call deoplete#custom#buffer_option('auto_complete', v:false)
endfunction
function! g:Multiple_cursors_after()
  " call deoplete#custom#buffer_option('auto_complete', v:true)
endfunction
"}}}

"{{{2 			 	 NVIM COMPLETION MANAGER TEST goddamn it's so fucking fast i cant even. fuck Shougo

let g:cm_smart_enable=1 "disable fucker
let g:cm_auto_popup =1
" let g:cm_matcher = {'module': 'cm_matchers.abbrev_matcher', 'case': 'smartcase'} "fuzzy matcher!
let g:cm_matcher = {'module': 'cm_matchers.fuzzy_matcher', 'case': 'smartcase'} "fuzzy matcher!
let g:cm_complete_start_delay 							=5 			"ms
let g:cm_complete_delay 										=10

" let g:cm_completekeys												="\<Plug>(cm_complete)"
"default. or	 "\<Plug>(cm_completefunc)" or "\<Plug>(cm_omnifunc)"
let g:cm_refresh_length 			=[[1,3],[7,2]]			"default [[1,4],[7,3]]  arg[1] min prio, [2] min chars typed before refresh

"NCM version of neosnippet mapping below, think its just a wrapper for the <expr> thing so no need
" inoremap <silent> <CR> <c-r>=cm#sources#neosnippet#trigger_or_popup("\<Plug>(neosnippet_expand_or_jump)")<cr>
"}}}
"{{{2 			 	 NCM2

function! NCM2Init()
  if !get(g:, 'loaded_ncm2', 0) | return | endif
  augroup NCM2 | autocmd!
    autocmd BufEnter * call ncm2#enable_for_buffer()
    autocmd BufEnter * imap	 <expr> <C-K>   pumvisible() ? "\<Up>" : "\<C-K>"
    "some idiot is overwriting my C-k mapping...
  augroup END
  " let g:ncm2#auto_popup =1 "default
  " let g:ncm2#filter ='same_word'
  let g:ncm2#popup_limit          =80
  let g:ncm2#popup_delay          =50 "120 "default 60
  let g:ncm2#complete_length 			=[[1,3],[7,2]]			"default [[1,4],[7,3]]  arg[1] min prio, [2] min chars typed before refresh

  " example how to disable individual languageclient source
  " call ncm2#override_source('LanguageClient_python', {'enable': 0})
  "
  "fix below for clj if lsp keeps fucking me
  " au User Ncm2Plugin call ncm2#register_source({
  "         \ 'name' : 'fireplace', 'priority': 9, 'subscope_enable': 1,
  "         \ 'scope': ['clj','clojure'],
  "         \ 'mark': 'fire',
  "         \ 'word_pattern': ''[\w!$%&*+/:<=>?@\^_~\-\.#]*'',
  "         \ 'complete_pattern': ':\s*',
  "         \ 'on_complete': ['ncm2#on_complete#delay', 180,
  "         \                 'ncm2#on_complete#omni', 'csscomplete#CompleteCSS'],
  "         \ })
endfunction

" function! Multiple_cursors_before()
"   " call deoplete#custom#buffer_option('auto_complete', v:false)
"   call ncm2#lock('vim-multiple-cursors')
" endfunction
" function! Multiple_cursors_after()
"   " call deoplete#custom#buffer_option('auto_complete', v:true)
"   call ncm2#unlock('vim-multiple-cursors')
" endfunction

"}}}

let g:clang_library_path                  ='/usr/local/opt/llvm/lib'
let g:ncm2_pyclang#library_path           =g:clang_library_path

"{{{2 				LANGUAGE SERVER CLIENT
function! InitLanguageClient()
" defaults:
" let g:LanguageClient_autoStart            =0
" let g:LanguageClient_diagnosticsEnable    =1
let g:LanguageClient_loadSettings         =0
" let g:LanguageClient_settingsPath         ='~/.config/nvim/settings.json'
" let g:LanguageClient_settingsPath         ='/Users/tolgraven/.config/nvim/settings.json'
" let g:LanguageClient_changeThrottle       =0.10
" let g:LanguageClient_omniCompleteResults
let g:LanguageClient_selectionUI          ="quickfix"
let g:LanguageClient_signColumnAlwaysOn 	=0
let g:LanguageClient_windowLogMessageLevel='Info'  "Warning
let g:LanguageClient_completionPreferTextEdit=0 "dunno
let g:LanguageClient_loggingLevel         ='DEBUG'
let g:LanguageClient_loggingFile          ='/Users/tolgraven/.cache/nvim/languageclient.log'
let g:LanguageClient_serverStderr         ='/Users/tolgraven/.cache/nvim/languageclient-err.log'
let g:LanguageClient_hasSnippetSupport    =0  "until they fix their snippets to actually work...
let g:LanguageClient_waitOutputTimeout    =5  "default 10

" let g:LanguageClient_fzfOptions           ='figure out'
let g:LanguageClient_fzfContextMenu =0 "test off
let $LSP_FTS ="c,cpp,clojure,python,lua"

" augroup LanguageClient_config | au!
"   au BufEnter * let b:Plugin_LanguageClient_started = 0
"   au User LanguageClientStarted let b:Plugin_LanguageClient_started = 1
"   au User LanguageClientStopped let b:Plugin_LanguageClient_stopped = 0
"   au CursorMoved * if get(b:, "Plugin_LanguageClient_started", 0) && exists(LanguageClient_textDocument_hover) | silent! call LanguageClient_textDocument_hover() | endif
" augroup END
let g:Plugin_LanguageClient_running       =0
augroup LanguageClient_config
  autocmd!
  autocmd User LanguageClientStarted      let g:Plugin_LanguageClient_running =1
  autocmd User LanguageClientStopped      let g:Plugin_LanguageClient_running =0
  " autocmd CursorMoved c,cpp,clojure,python,lua    if g:Plugin_LanguageClient_running | call LanguageClient_textDocument_hover() | endif
  " autocmd CursorMoved $LSP_FTS       if g:Plugin_LanguageClient_running == 1 | call LanguageClient_textDocument_hover() | endif
  " autocmd CursorMoved $LSP_FTS      if g:Plugin_LanguageClient_running == 1 && exists('*LanguageClient_textDocument_hover') | call LanguageClient_textDocument_hover() | endif
  " autocmd CursorMoved $LSP_FTS      if exists('*LanguageClient_textDocument_hover') | call LanguageClient_textDocument_hover() | endif

augroup end

      " \ 'c': ['cquery', '--log-file=/tmp/cq.log'],
let g:LanguageClient_serverCommands={
			\ 'python': ['pyls', 'ruff', 'pyright'],
      \ 'clojure': ['clojure-lsp'],
      \ 'cpp': ['cquery', '--init={"cacheDirectory": "/tmp/cquery/"}'],
      \ 'c': ['cquery'],
      \ 'lua': ['lua-lsp'],
			\ }
      " \ 'cpp': ['cquery', '--log-file=/tmp/cq.log'],
      " \ 'cpp': ['cquery', '--log-file-append=/tmp/cq.log', '--init={"cacheDirectory": "/tmp/cquery/", "progressReportFrequencyMs": -1"}'],
" --init='{ "cacheDirectory": "/work/cquery-cache/chrome/", "progressReportFrequencyMs": -1}'
" lua-lsp: luarocks install --server=http://luarocks.org/dev lua-lsp
      " \ 'cpp': ['cquery --languageserver'],
      " \ 'cpp': ['clangd'],

let g:LanguageClient_diagnosticsDisplay ={
    \   1: {'name':       'Error',
    \       'texthl':     'ALEError',
    \       'signText':   '✖_',
    \       'signTexthl': 'ALEErrorSign',},
    \   2: {'name':       'Warning',
    \       'texthl':     'ALEWarning',
    \       'signText':   '_',
    \       'signTexthl': 'ALEWarningSign', },
    \   3: {'name':       'Information',
    \       'texthl':     'ALEInfo',
    \       'signText':   'ℹ_',
    \       'signTexthl': 'ALEInfoSign',},
    \   4: {'name':       'Hint',
    \       'texthl':     'ALEInfo',
    \       'signText':   '➤_',
    \       'signTexthl': 'ALEInfoSign', },
    \ }
endfunction

if get(g:, "use_LanguageClient", 0) | call InitLanguageClient() | endif

"}}}
"{{{2 				LSP
" let g:lsp_enabled =0 "shit aint ready for use soz
" if get(g:, 'lsp_enabled', 0)
"   if executable('cquery')
"     au User lsp_setup call lsp#register_server({
"         \ 'name': 'cquery',
"         \ 'cmd': {server_info->['cquery']},
"         \ 'root_uri': {server_info->lsp#utils#path_to_uri(lsp#utils#find_nearest_parent_file_directory(lsp#utils#get_buffer_path(), 'compile_commands.json'))},
"         \ 'initialization_options': { 'cacheDirectory': '/tmp/cquery/cache' },
"         \ 'whitelist': ['c', 'cpp', 'objc', 'objcpp', 'cc'],
"         \ })
"   endif
"   if executable('clojure-lsp')
"     au User lsp_setup call lsp#register_server({
"         \ 'name': 'clojure-lsp',
"         \ 'cmd': {server_info->['clojure-lsp']},
"         \ 'root_uri': {server_info->lsp#utils#path_to_uri(lsp#utils#find_nearest_parent_file_directory(lsp#utils#get_buffer_path(), 'project.clj'))},
"         \ 'whitelist': ['clj', 'clojure', 'cljs'],
"         \ })
"   endif
" endif


"{{{2 				 NEOSNIPPET
let g:neosnippet#enable_snipmate_compatibility=1
" let g:neosnippet#enable_completed_snippet 		=1

"}}}


"{{{2 					JEDI
let g:jedi#auto_vim_configuration 					=1
let g:jedi#use_tabs_not_buffers 						=0
let g:jedi#smart_auto_mappings 							=0
let g:jedi#auto_close_doc 									=1

let g:jedi#completions_enabled 							=0

let g:jedi#goto_command             = '<leader>gc'  "(default: '<leader>d')
let g:jedi#goto_assignments_command = '<leader>ga' 	"(default: '<leader>g') setup a ft autocommand...
let g:jedi#goto_definitions_command = '<leader>gd'
let g:jedi#documentation_command    = 'K'
let g:jedi#usages_command           = '<leader>gu'   "(default: '<leader>n')
let g:jedi#rename_command           = '<leader>gr'	"(default: '<leader>r')
" let g:jedi#completions_command      = ''	"(default: '<C-Space>')

"}}}
" semshi, python semantic hl...

" let g:chromatica#libclang_path						='/usr/local/opt/llvm/lib'
let g:chromatica#libclang_path						='/usr/local/opt/llvm/lib/libclang.dylib'
let g:chromatica#enable_at_startup				=0			"loads for all fts but works-ish, since restricting autoload through vimplug
let g:chromatica#highlight_feature_level	=1			"guess need to define all those extra groups for it to work...
let g:chromatica#responsive_mode					=1      "dont wait for insert exit to update...
let g:chromatica#delay_ms									=100		"default 80, test if needed
let g:chromatica#enable_log								=0			"temp

" let g:user_emmet_install_global           =0      "no html in other langs
let g:Unicode_ShowPreviewWindow						=1


"{{{1 				FUNCTIONS

"{{{2 				 WINDOW STUFF feat. TMUX. make plug proper-vim-tmux-integration

" MOVED to proper-vim-tmux-nav I guess? double check muh diff

" function! WindowResize(sign, amount) 	"resize window by direction instead of +- etc
" 	if winnr('$') == 1	| let pass_to_tmux = 1
" 	else								| let initial = winnr() 	"save the original window index
" 		let isvert = (a:sign =~ '<\|>') ? 'vertical ' : ''
" 		let anchor = (isvert == 'vertical ') ? 'h' : 'k'
" 		let prefix = (a:sign =~ '<\|-') ? '-' : '+'
" 		execute 'noautocmd wincmd ' . anchor
" 		if winnr()	!= initial 	"did find other window towards anchor point
" 			"edge case: trying to resize from bottom/right window if have three, flips. so test moving again...
" 			let new = winnr() | execute 'noautocmd wincmd ' . anchor
" 			if winnr() != new   "did find third win. Anchor is flipped, so change strategy
" 				execute 'noautocmd ' . initial . 'wincmd w'
" 				execute 'noautocmd ' . isvert . 'resize ' .(prefix == '+' ? '-' : '+').a:amount
" 			else			"no third window this direction
" 				execute 'noautocmd ' . isvert . 'resize ' .prefix.a:amount
" 				execute 'noautocmd ' . initial . 'wincmd w'
" 			endif
" 		else				"try other side
" 			" if anchor == 'h' | noautocmd wincmd l | else | noautocmd wincmd j  | endif
" 			execute 'noautocmd wincmd ' . (anchor == 'h' ? 'l' : 'j')
" 			if winnr() != initial	"moved away from anchor. switch back, then resize
" 				execute 'noautocmd' . initial . 'wincmd w'
" 				execute 'noautocmd ' . isvert . ' resize ' .prefix.a:amount
" 			else 	| let pass_to_tmux = 1 | endif	"def nothing to resize in vim
" 		endif
" 	endif
"
" 	if get(l:, 'pass_to_tmux', 0)
" 			let vim_to_tmux ={ '<':'-L', '>':'-R', '+':'-D', '-':'-U' }
" 			let tmuxcmd = vim_to_tmux[a:sign]
" 			execute 'call system("tmux resize-pane' . tmuxcmd .' '. a:amount '")'
" 	endif
" endfunction

" 		if winnr()	== initial 	"couldnt switch window, try other direction (just to check)
" 			if check == 'h' | noautocmd wincmd l  | else | noautocmd wincmd j  | endif
" 			if winnr()== initial   | let pass_to_tmux = 1		"def nothing to resize, passing back to tmux
" 			else 		"moved away from anchor. switch back, then resize
" 				execute 'noautocmd' . initial . 'wincmd w'
" 				execute a:amount . 'wincmd' . a:sign
" 			endif
" 		else 			"did succeed switching towards anchor. So resize, then go back to orig win.
" 			"edge case: trying to resize from bottom window if have three, flips. so test moving again...
" 			if check == 'k' | let middle = winnr() | noautocmd wincmd k
" 				if winnr() != middle | execute 'noautocmd' . initial . 'wincmd w'
" 					let a:sign = a:sign == '+' ? 'l' : '+' | echomsg a:sign | endif | endif
" 			execute a:amount . 'wincmd' . a:sign
" 			execute 'noautocmd' . initial . 'wincmd w'
" 		endif
" 	endif
" 	if get(l:, 'pass_to_tmux', 0)
" 			let vim_to_tmux ={ '<':'-L', '>':'-R', '+':'-D', '-':'-U' }
" 			let tmuxcmd = vim_to_tmux[a:sign]
" 			execute 'call system("tmux resize-pane' . tmuxcmd .' '. a:amount '")'
" 	endif
" endfunction

" function! WindowMaximize()
" 	let numwindows = winnr('$')
" 	if numwindows == 1
" 		call system('tmux resize-pane -Z')
" 	else  "just to get around vint bug saying all bangs are wrong lol...
" 		execute 'MaximizerToggle!'
" 	endif
" endfunction

function! WindowRotate()
	let initial = winnr() 			"save the original window index, jump to the first window
	execute 'noautocmd' . 1 . 'wincmd w'
	wincmd l
	if winnr() != 1 | wincmd J  "succeeded moving to the right window. make it the bottom window
	else | wincmd H | endif 		"cannot move to the right, so we are at the top. make it the left window.

	execute initial . 'wincmd w'
	" restore focus to the initial window
endfunction

"{{{2					TOGGLE PREVIEW/ETC WINDOW
function! PreviewWindowToggle()
	for nr in range(1, winnr('$'))
		if getwinvar(nr, "&previewwindow") == 1	" found a preview
      "here i guess save state if want toggle to be possible?
			pclose
		endif
	endfor
	return 0
endfunction
"{{{2					TOGGLE VAR
function! ToggleOptionFromList(setter, one, two, ...)
	execute 'if '.a:setter. '=='. a:one.'|'.a:setter.'='.a:two.'|'.else.'|'.a:setter.'='.a:one.'| endif'
endfunction
"{{{2 				 SCROLL SCREEN NOT CURSOR
function! ScrollToPercent(percent)
		let movelines=winheight(0)*(50-a:percent)/100
		echo movelines
		if movelines<0
				let motion='k'
				let rmotion='j'
				let movelines=-movelines
		elseif movelines>0
				let motion='j'
				let rmotion='k'
		else
				return 0
		endif
		if has('float') && type(movelines)==type(0.0)
				let movelines=float2nr(movelines)
		endif
		execute 'normal! zz'.movelines.motion.'zz'.movelines.rmotion
endfunction

"{{{2 				 STAY STILL, STUPID CURSOR
function! KeepCursor(cmd)
  let a:saved_cursor_pos = getpos('.')
  execute a:cmd
  call setpos('.', a:saved_cursor_pos)
endfunc

function! Stay(force) " function! Stay()
  if a:force != v:true && !empty(get(b:, 'saved_cursor_pos', 0))
    call setpos('.', b:saved_cursor_pos)
    unlet b:saved_cursor_pos
  else
    " let b:saved_cursor_pos = getpos('.')
    let b:saved_cursor_pos = getcurpos()   "includes curswant prefered column
  endif
endfunc

function! StayingPut(cmd)
    let g:saved_cursor_pos = getpos('.')
    exec 'normal '.a:cmd
    call setpos('.', g:saved_cursor_pos)
endfunc
"  {{{2 				 CAPTURE OUTPUT TO BUFFER
function! CaptureOutput(runCmd) "so can search map and other shit that otherwise ends up in more
	tabnew
	setlocal buftype=nofile bufhidden=wipe
	setlocal nobuflisted noswapfile
	put = execute(a:runCmd)			"new way
	" redir @a
	" silent execute a:runCmd
	" put a
	set syntax=vim
	nnoremap <silent><buffer> q :quit<CR>
	normal! gg
endfun

function! ShowSyntaxColors() " opens new buf with this shit to skip the stupid more flood
	tabnew
	" nunmap <buffer>#|					 " unmap lista... works?
	vmapclear
	setlocal buftype=nofile bufhidden=hide
	setlocal nobuflisted noswapfile
	silent source $VIMRUNTIME/syntax/hitest.vim
	call ReloadVimRc()
endfun

function! ShowNamedColors() " opens new buff with this shit so dont stuff with the stupid more flood
	"Optional: First enter ":let g:rgb_fg=1" to highlight foreground only.
	tabnew
	setlocal buftype=nofile bufhidden=hide
	setlocal nobuflisted noswapfile
	silent source ~/.vim/color-names.vim
endfun

function! TestPerformance()
	let pro_file = '~/.vim/profile.log'

	if v:profiling == 0
		echo "saving profile report in" pro_file

		execute 'profile start ' . pro_file
		profile func *
		profile file *
	else
		echo "stopping performance profiling"
		profile stop

		execute 'tabnew ' . pro_file
		setfiletype vim
		normal! G
		" per script information:
		" let timings=[]
		" g/^SCRIPT/call add(timings, [getline('.')[len('SCRIPT  '):], matchstr(getline(line('.')+1), '^Sourced \zs\d\+')]+map(getline(line('.')+2, line('.')+3), 'matchstr(v:val, ''\d\+\.\d\+$'')'))
		" enew
		" call setline('.', ['count total (s)   self (s)  script']+map(copy(timings), 'printf("%5u %9s   %8s  %s", v:val[1], v:val[2], v:val[3], v:val[0])'))
	endif
	" cmds are :syntime on, move around a bit, :syntime report. shows in current win so need to open new one or run from elsewhere
	" also: nvim --startuptime file " profiles startup...
	" nvim -V 2>&1 | lnav -t
endfun

" {{{2 				 GET SCRIPT SNR NUMBER
" You can retrieve a script's <SNR> by parsing the output of :scriptnames. The following function will do just that for either the script's full filename, or a fragment of it (as long as it uniquely identifies the one you want).
function! GetScriptNumber(script_name) " Return the <SNR> of a script.
		" Args: script_name : (str) The name of a sourced script.
		" Return: (int) The <SNR> of the script; if the script isn't found, -1.
		redir => scriptnames
		silent! scriptnames
		redir END

		for script in split(l:scriptnames, "\n")
				if l:script =~ a:script_name | return str2nr(split(l:script, ":")[0]) | endif
		endfor

		return -1
endfunction

"{{{2					 TIME MULTIPLE ITERATIONS
function! Time(com, ...)
	let time = 0.0
	let numberOfTimes = a:0 ? a:1 : 100
	for i in range(numberOfTimes + 1)
		let t = reltime()
		execute a:com
		let time += reltime(t)[1]
	echo i.'/'.numberOfTimes . 'Total: ' . printf('%.3', time)
		redraw
	endfor
	echo 'Average time: '.string(numberOfTimes / i)
endfunction

""{{{2 				 VISUAL SEARCH AND REPLACE

function! EscapeString (string) "Escape special characters in a string for exact matching. This is useful to copying strings from the file to the search tool. Based on http://peterodding.com/code/vim/profile/autoload/xolox/escape.vim
	let string = a:string
	let string = escape(string, '^$.*\/~[]') 					"Escape regex characters
	let string = substitute(string, '\n', '\\n', 'g') "Escape line endings
	return string
endfunction

function! GetVisual() range "Get the current visual block for search and replace, via a string escape function. Based on http://stackoverflow.com/questions/676600/vim-replace-selected-text/677918#677918
	let reg_save = getreg('"') | let regtype_save = getregtype('"')
	let cb_save = &clipboard | set clipboard& 			"Stash current register and clipboard

	normal! ""gvy
	let selection = getreg('"') 										"Put the current visual selection in the \" register
	call setreg('"', reg_save, regtype_save) 				"Put the saved registers and clipboards back
	let &clipboard = cb_save

	let escaped_selection = EscapeString(selection) "Escape any special characters in the selection
	return escaped_selection
endfunction

"{{{2 				DUPLICATE LINE
function! DuplicateLine()
	let col   = virtcol('.')
	let stash = getreg('"')
	let type  = getregtype('"')
	yank | put
	call setreg('"', stash, type)
	call cursor(0, col)
endfunction

"{{{2 				 FZF utils

"{{{3 				 FZF NAV buffers
function! s:buflist()
  redir => ls
  silent ls
  redir END
  return split(ls, '\n')
endfunction

function! s:bufopen(e)
  execute 'buffer' matchstr(a:e, '^[ 0-9]*')
endfunction
"}}}
nnoremap <silent> <Leader><CR>  :call fzf#run({'source': reverse(<sid>buflist()),
                                            \ 'sink': function('<sid>bufopen'),
                                            \ 'options': '+m', 'down': len(<sid>buflist()) + 2 })<CR>

" fzf locate command integration
command! -nargs=1 -bang Locate call fzf#run(fzf#wrap({'source': 'locate <q-args>', 'options': '-m'}, <bang>0))

"{{{3 					FZF LINE SEARCH OPEN BUFFERS
function! s:line_handler(l)
let keys = split(a:l, ':\t')
exec 'buf' keys[0]
exec keys[1]
normal! ^zz
endfunction

function! s:buffer_lines()
let res = []
for b in filter(range(1, bufnr('$')), 'buflisted(v:val)')
  call extend(res, map(getbufline(b,0,"$"), 'b . ":\t" . (v:key + 1) . ":\t" . v:val '))
endfor
return res
endfunction
"}}}
command! FZFLines call fzf#run({'source': <sid>buffer_lines(), 'sink': function('<sid>line_handler'), 'options': '--extended --nth=3..', 'down': '60%'})

"{{{3 					FZF narrow Ag search
function! s:ag_to_qf(line)
let parts = split(a:line, ':')
return {'filename': parts[0], 'lnum': parts[1], 'col': parts[2],
      \ 'text': join(parts[3:], ':')}
endfunction

function! s:ag_handler(lines)
if len(a:lines) < 2 | return | endif

let cmd = get({'ctrl-x': 'split',
            \ 'ctrl-v': 'vertical split',
            \ 'ctrl-t': 'tabe'}, a:lines[0], 'e')
let list = map(a:lines[1:], 's:ag_to_qf(v:val)')

let first = list[0]
execute cmd escape(first.filename, ' %#\')
execute first.lnum
execute 'normal!' first.col.'|zz'

if len(list) > 1
  call setqflist(list)
  copen
  wincmd p
endif
endfunction
"}}}
command! -nargs=* Ag call fzf#run({'source':  printf('ag --nogroup --column --ignore "*.svg" --color "%s"', escape(empty(<q-args>) ? '^(?=.)' : <q-args>, '"\')),
\ 'sink*':    function('<sid>ag_handler'),
\ 'options': '--ansi --expect=ctrl-t,ctrl-v,ctrl-x --delimiter : --nth 4.. '.'--multi --bind=ctrl-a:select-all,ctrl-d:deselect-all '.'--color hl:68,hl+:110',
\ 'down':    '50%' })

" Files + devicons {{{3
function! Fzf_dev()
let l:fzf_files_options=
      \ '--preview "echo {} | tr -s \" \" \"\n\" | tail -1 | xargs highlight | head -'.&lines.'"'
      " \ '--preview "echo {} | tr -s \" \" \"\n\" | tail -1 | xargs rougify | head -'.&lines.'"'
function! s:files()
  let l:files = split(system($FZF_DEFAULT_COMMAND), '\n')
  return s:prepend_icon(l:files)
endfunction

function! s:prepend_icon(candidates)
  let l:result = []
  for l:candidate in a:candidates
    let l:filename = fnamemodify(l:candidate, ':p:t')
    let l:icon = WebDevIconsGetFileTypeSymbol(l:filename, isdirectory(l:filename))
    call add(l:result, printf('%s %s', l:icon, l:candidate))
  endfor

  return l:result
endfunction

function! s:edit_file(item)
  let l:parts = split(a:item, ' ')
  let l:file_path = get(l:parts, 1, '')
  execute 'silent e' l:file_path
endfunction

call fzf#run({
      \ 'source': <sid>files(),
      \ 'sink':   function('s:edit_file'),
      \ 'options': '-m ' . l:fzf_files_options,
      \ 'down':    '40%' })
endfunction
" }}}
command! F call Fzf_dev()

" Search word {{{3
function! FzfLineHandler(l)
let keys = split(a:l, ':')
exec keys[0]
normal! ^zz
endfunction

function! FzfSearchWord()
  let g:fzf_ft=&ft
  call fzf#run({
  \   'source':  map(getline(1, '$'), '(v:key + 1) . ": " . v:val '),
  \   'sink':    function('FzfLineHandler'),
  \   'options': '+s -e --ansi'})
  let g:fzf_ft=''
endfunction


let g:fzf_ft=''
augroup FZF
  autocmd!
  autocmd! FileType fzf if strlen(g:fzf_ft) | silent! let &ft=g:fzf_ft | endif
augroup END
"}}}
nmap <Leader>7  :call FzfSearchWord()<Cr>


"{{{2 					RANDOM - RANGER n stuff
function! RangerExplorer()
		exec "silent !ranger --choosefile=/tmp/vim_ranger_current_file " . expand("%:p:h")
		" exec "Tnew !ranger --choosefile=/tmp/vim_ranger_current_file " . expand("%:p:h")
		if filereadable('/tmp/vim_ranger_current_file')
				exec 'edit ' . system('cat /tmp/vim_ranger_current_file')
				call system('rm /tmp/vim_ranger_current_file')
		endif
		redraw!
endfun

"}}}

"--------------
" END FUNCTIONS
"--------------


"{{{1        COMMANDS

" :CD - change window-local CWD to dir of curr open buffer
"{{{2 					V - wrap :Verbose
function! V(args)
	execute ':Verbose ' . a:args
	silent! wincmd P			" jump to preview window
	if !&previewwindow | return | endif

	setlocal modifiable
	silent delete _
	" remove first line containing name of run command
	normal! G
	" jump to last line
	clearjumps
	setlocal syntax  =vim
	setlocal buftype   =nowrite
	setlocal bufhidden =wipe
	setlocal nofoldenable
	silent execute 'file ' . a:args
	" if exists(':AirlineRefresh')
	" 	AirlineRefresh
	" endif
endfunction
command! -nargs=* V call V('<args>')
"}}}

"{{{2 					Echo - :V w/o verbosity
"function! Echo(args)
"  "fix?
"	redir => echo
"	silent! scriptnames
"	redir END
"endfunction
" command! -nargs=* Echo call CaptureOutput('<args>')
"}}}

"{{{2 					GgrepHistory  "grep all git-log history
command! -nargs=* GgrepHistory :G log --all -p -i -G '<args>'|set modifiable|Meta <args>
" --all branches/tags, -i case insensitive, -p show diffs, -G regex search
"  obvs coolest if just dump all first and then search but blabla
"  really need to fixup metabuffer at some point. maybe fork fzf or something?
"}}}


command! -bar JSONFormat :%!jq '.'

" auto-resolves symlink & opens true loc so cd, git (well, fugitive...) etc can work more better.
" refuses to load orig path otherwise even manually... so it must actually already be resolving, to know it's the same file? stupid...
" think it's causing some bs tho "overwrite existing file? " yada
" command! FollowSymLink execute "file " . resolve(expand("%")) | edit
" augroup FollowSymLink | autocmd!
"   autocmd BufReadPost * FollowSymLink
" augroup END
"}}}


"{{{1 				KEY BINDINGS
" FIRST REAL CLEANUP EVER - wohoo. Been, what, four-five years by now?
" Forgot how much useless stuff got stuffed in there while I knew nothing and was experimenting
" trying to see what'd stick. And didn't have system caps-as-ctrl+esc, tab as meta-shift etc
" so went to some absurd lengths trying to stay on home row + space.
" 
" Still, lots of good (personal or well-known) essentials in here
"
" |"<BAR>-trick for comments makes sense when add syntax to properly fade them out

noremap <expr> j				v:count ? 'j' : 'gj'| "move intuitively when wrap on
noremap <expr> k				v:count ? 'k' : 'gk'
nmap <C-J>          <CR>
imap <C-J>          <CR>
cmap <C-J>          <CR>
nnoremap    <BS>        $ 
nnoremap <silent><M-Esc>   :execute "tabnext " . g:lasttab<CR>
nnoremap <silent><Leader><Esc>   <C-W>p

nnoremap <Leader>zt 		:set foldenable!<CR>|	"toggle use folds
nnoremap <Leader>zn 		:g//foldopen<CR>| 		"open all folds with search results..

nnoremap <M-'>					:cd ..<BAR>pwd<CR>|			"change pwd one dir up. same as my fish binding...
" nnoremap <M-Left>				:cd -
nnoremap <M-,>					q:k$|			"bring up last run command in insert... same as my fish binding
nnoremap <M-F>          q/kA|            "eh
nnoremap <M-.>					@:| 			"rerun last command. Same as my fish binding

nnoremap <expr><M-s>    ':%s/'.expand('<cword>').'/'|     "just quick replace...
nnoremap <expr><M-S>    ':%s/'.expand('<cWORD>').'/'

nnoremap <M-M>         :silent make<CR>
nnoremap <Leader>m     :make<CR>

nnoremap <silent>Q     :copen<CR>|    "then if open, nav there. if there, close it.


nnoremap <Leader><M-G><M-F>  :ALEDisable<CR>:AirlineToggle<CR>:DimInactiveOff<CR>let g:proper_smooth_disabled=1<CR>|  "etc..
" M-asdf/ASDF free btw... esp latter are one-handers so go hey
" also M-123nums

"{{{2           GOOD SPARE KEYS
" nnoremap <M-->				|	"something cool, pref related to comments?
" nnoremap <M-Left>
" nnoremap <M-~>
" nnoremap <M-^>
" nnoremap <M-+>

" nmap <Leader>+
" nmap <Leader>-
" nmap <Leader>.
" nmap <Leader>,
" nnoremap <M-0>

"{{{2 				 TAB/WINDOW NAVIGATION/UTILS through stupidity

"{{{            WINDOW AND TAB NAVIGATION
if !exists('g:lasttab') " Switch to last-active tab. dont overwrite if session already has
    let g:lasttab = 1 | let g:lasttab_before = g:lasttab
endif
augroup LastTab | autocmd!
  autocmd! TabLeave   *   let g:lasttab_before = g:lasttab | let g:lasttab = tabpagenr()
  autocmd! TabClosed  *   let g:lasttab = g:lasttab_before
augroup END
nnoremap <silent><Leader>gt   :execute "tabnext " . g:lasttab<CR>
nnoremap <silent><Leader>tn		:tabnew<CR>
nnoremap <silent><Leader>tr   :TabooRename <Right>|      "start rename

nnoremap  <M-W>           <C-w>w|  "not big difference eg 4<Tab-w> vs 4<C-w><C-w> but really nice still

"}}}

map	<silent>q.					q:<Esc>:set nonumber norelativenumber<CR>k$

inoremap jk             <Esc>| 		" exit insert mode more better easier. XXX how exlude ranger in terminal?
noremap  <Leader>u 		  :redo<CR>| "leader-u instead of just uu, so no timeout bs or issue repeating regular undo. note U to undo and then U again will redo back and forth photoshop-style

" vnoremap <Tab>          >gv|       "indent with tab in visual and keep selection
" vnoremap <S-Tab>        <gv|       "deindent

nnoremap 	Y 						y$|				 "so Y acts same as D and C.
nnoremap  R		  				gR|				 "virtual replace by default
nnoremap  x             "_x|       "make x not save to default "" register
vnoremap  x             "_x

xnoremap <expr>p 				'pgv"'.v:register.'y'| "paste-overwrite without yanking back replaced text, with register support. "The result of "xp would evaluate to pgv"xy, where x is the register."
noremap 	åp						p`[| 			 "paste without moving cursor
noremap 	ÅP 						P`[j| 		 "paste prepend, cursor stay, move down line
vnoremap <C-c>          "*y|			 "access system clipboard with childhood shortcut
nnoremap <M-C>          "*|			 "access system clipboard
nnoremap <Leader>p			"*p|			 "paste from system shortcut. iterm can be slow pasting in insert mode

nnoremap <Leader>J 			:m-2<BAR>j<CR>| "like J but join line ABOVE after current. Is good
nnoremap <silent><Leader>dt  d/\S<CR>:nohlsearch<CR>| "delete to first non-whitespace on any line, :nohlsearch rather than :set nohlsearch clears but retains setting...
nnoremap <silent><Leader>ds  d/\s<CR>:nohlsearch<CR>| "delete to first whitespace on any line. TODO these two, dont touch search reg...

nnoremap gV	            `[v`]|			    "highlight last inserted text (mirrors gv re-select)
noremap  cp             yap<S-}>p|      "duplicate surrounding block

nnoremap <Leader>a 			a<Space><Esc>|  "easy insert space to left or right without changing mode. like
nnoremap <Leader>i 			i<Space><Esc>|  "C-c was since means no au insertleave, but esc slower, seems to have gotten better tho
nnoremap <Leader>A 			a<Space><Esc>h 
nnoremap <Leader>I 			i<Space><Esc>l
nnoremap <Leader><Tab> 	i<Tab><Esc>l|	 	"insert tabs from normal mode
nmap <silent> <M-i>     "=nr2char(getchar())<CR>P|  "insert any one char from normal mode. like reverse insert C-o

nnoremap <silent><Esc>  :nohlsearch<BAR>call sneak#util#removehl()<Esc>| "better than specific binding: esc clears hlsearch if in normal mode, clears sneaks matchadds. cant use sneak#cancel() anymore because it deletes the mapping lol


"{{{2										PUMENU / DEOPLETE / SNIPPER MAPPINGS
"FINALLY SANITY GODDAMN. cancels comp incl removing anything already inserted, but stays in normal mode! with completeopt "longest,menuone,preview,noinsert,noselect", guess those last two are the key...
"XXX: tho should add a check for whether anything is actually selected, in the popup. That way quick auto deoplete suggestions wont block exiting on first esc...
iunmap <Esc>
iunmap <CR>
" inoremap <expr><Esc> pumvisible() ? "\<C-e>" : "\<Esc>"| "works even though ive rebound C-E, thanks to prior inoremap...
" inoremap <expr><Esc><Esc> pumvisible() ? "\<C-E>\<Esc>" : "\<Esc>\<Esc>"| "ensure not get stuck with re-popups
" inoremap <expr> <Esc> pumvisible() ? deoplete#close_popup().deoplete#undo_completion() : "\<Esc>"|		"seems to work. undo_completion() is crazy fucked when called directly/alone though.
" "\<C-E>\<Esc>" goes back to normal no matter what, so no go...	"\<C-E>\<C-E>" need like 'C-E, wait til popup, C-E again'
" inoremap <expr> <C-Space> deoplete#complete_common_string()

"		" \ : (neosnippet#jumpable() ? "\<Plug>(neonsippet_jump)"
"		" \ : (deoplete#complete_common_string().deoplete#mappings#manual_complete())))
"   " \ : "\<Plug>(ncm2_manual_trigger)"))| "wtf's with the () ' shite
" inoremap <silent><expr> <Tab>
"   \ pumvisible() ? '<C-n>' :
  " \ copilot#Accept("\<CR>")

" inoremap <silent><expr> <C-F> copilot#Accept("\<CR>")
  " \ CheckBS() ? copilot#Accept("\<CR>") :
  " \ '<Tab>'
  " \ neosnippet#jumpable() ? "\<Plug>(neosnippet_jump)" :
  " \ pumvisible() ? coc#_select_confirm() :
  " \ coc#expandableOrJumpable() ? "\<C-r>=coc#rpc#request('doKeymap', ['snippets-expand-jump',''])\<CR>" :
" inoremap <silent><expr> <Tab>
"   \ pumvisible() ? '<C-n>' :
"   \ coc#jumpable() ? "\<C-r>=coc#rpc#request('doKeymap', ['snippets-jump',''])\<CR>" :
"   \ CheckBS() ? "\<Tab>" :
"   \ coc#refresh()
"   " \ pumvisible() ? coc#_select_confirm() :
"   " \ coc#expandableOrJumpable() ? "\<C-r>=coc#rpc#request('doKeymap', ['snippets-expand-jump',''])\<CR>" :
" let g:coc_snippet_next = '<tab>'

inoremap <expr> <S-Tab>		pumvisible() ? '<C-p>' : '<S-Tab>'
inoremap <expr> <C-n>			pumvisible() ? '<C-n>' : '<C-n><C-r>=pumvisible() ? "\<Down>" : ""<CR>'
inoremap <expr> <C-p>			pumvisible() ? '<C-p>' : '<C-p><C-r>=pumvisible() ? "\<Up>" : ""<CR>'
" ^ dunno wtf second part of this actually is supposed to do. results in some atrociously big user completion thing.
inoremap <expr> <C-y>     pumvisible() ? '<C-y>' : '<C-c>p`[i'|  "accept completion, else readline-style paste

function! CheckBS() abort
	let l:col = col('.') - 1
	return !l:col || getline('.')[l:col - 1]  =~ '\s'
endfunction

" seems new default way. snippets etc hook on confirm so. <CR> finally gives newline when nothing selected!  <C-g>u dont fuck up undo chain (h i_CTRL-G_U)
" inoremap <expr> <CR> complete_info()["selected"] != "-1" ? "\<C-y>" : "\<C-g>u\<CR>"

"expands/jumps, otherwise default for pumvisible (insert selection, but newline if nothing selected)
"inoremap <silent><expr> <CR>
"  \ coc#expandableOrJumpable()?
"  \ "\<C-r>=coc#rpc#request('doKeymap', ['snippets-expand-jump',''])":
"  \ "\<C-g>u\<CR>\<c-r>=coc#on_enter()\<CR>"
   
  " \ "\<C-r>=coc#rpc#request('doKeymap', ['snippets-expand-jump',''])\<CR>":
  " 
  " \ "\<CR>"
  " \ pumvisible() ? '<CR>' :
  " \ pumvisible() ? '<C-y>' :
  " \ pumvisible() ? coc#_select_confirm() :
  " \ pumvisible() ? coc#_confirm() :
  " \ coc#jumpable() ? "\<C-r>=coc#rpc#request('doKeymap', ['snippets-jump',''])\<CR>" :
" imap		 <expr> <CR>	  neosnippet#expandable_or_jumpable() ? "\<Plug>(neosnippet_expand_or_jump)"
" imap		 <expr> <CR>	  neosnippet#expandable_or_jumpable() ? cm#sources#neosnippet#trigger_or_popup("\<Plug>(neosnippet_expand_or_jump)")
"                                            \ : pumvisible() ? '<C-Y>'
"                                                           \ : "\<CR>\<Plug>AutoPairsReturn"
" vmap		 <expr> <CR>	  neosnippet#expandable_or_jumpable() ? cm#sources#neosnippet#trigger_or_popup("\<Plug>(neosnippet_expand_or_jump)") : "\<CR>"
" smap		 <expr> <CR>	  neosnippet#expandable_or_jumpable() ? cm#sources#neosnippet#trigger_or_popup("\<Plug>(neosnippet_expand_or_jump)") : "\<CR>"
" xmap		 <expr> <CR>	  neosnippet#expandable_or_jumpable() ? cm#sources#neosnippet#trigger_or_popup("\<Plug>(neosnippet_expand_or_jump)") : "\<CR>"
" Note: These last few must be "imap" and "smap" due to <Plug>

" inoremap <silent> <C-u> <c-r>=cm#sources#neosnippet#trigger_or_popup("\<Plug>(neosnippet_expand_or_jump)")<cr>
" inoremap <expr> <C-u>   cm#sources#neosnippet#trigger_or_popup("\<Plug>(neosnippet_expand_or_jump)")

" inoremap <expr> <C-h>   deoplete#smart_close_popup()."\<C-h>"
" inoremap <expr> <BS>		deoplete#smart_close_popup()."\<BS>"
" inoremap <expr> <C-g>		deoplete#undo_completion()
" inoremap <expr> <C-l>   deoplete#refresh()


" inoremap		 <expr> <C-f>		pumvisible() ? "\<PageDown>" : "\<C-f>"|  " Scroll pages in pumenu
" inoremap		 <expr> <C-b>		pumvisible() ? "\<PageUp>" :   "\<C-b>"
" inoremap		 <expr> <C-d>		pumvisible() ? "\<PageDown>" : "\<C-d>"
" inoremap		 <expr> <C-u>		pumvisible() ? "\<PageUp>" :   "\<C-u>"
" " scroll down pumenu...otherwise start <c-x><c-o> completion. where/when the fuck is this from? nuke...
" " inoremap <expr> <M-,>		pumvisible() ? '<C-n>' : '<C-x><C-o><C-n><C-p><C-r>=pumvisible() ? "\<lt>Down>" : ""<CR>'

" " imap     <C-K> 		    <C-o>D| 	"kill-line. C-k by default seems to do exactly same as C-v (insert next char literally)?
" inoremap		 <expr> <C-j>   pumvisible() ? "\<Down>" : "\<C-j>"|  "j/k same as n/p in pmenu
" inoremap		 <expr> <C-k>   pumvisible() ? "\<Up>"   : "\<C-o>D"| " readline-style C-k
" " imap		 <expr> <C-k>   pumvisible() ? "\<Up>" : "\<C-k>"
"}}}


"{{{2 		  	CUMBERSOME SWEDISH LAYOUT
"{{{3 		  	Access keys found in US layout like [ ] a bit easier
nmap å 									/|				"search, and works recydled in other binds bc nmap
" nmap ö                  [| 				"doesnt seem to work properly :(
" nmap ä                  ]
" nmap <C-ö>              <C-[>
" nmap <C-ä>              <C-]>
" nnoremap <C-ö>              <C-[>
nnoremap <C-G>              <C-]>|    "good cause <C-G> bit useless, mirrors <C-T> nicely (like I/O), åä remap not working anyways...
nmap Ö                  {| 				"
nmap Ä                  }
" nmap ¨ 								^| 				"now via ukelele, ^ on shift-thatbutton, ~ instead of ¨ on reg press
"}}}
"{{{3          FIX BASIC KEY SWAPS if dont have custom Ukulele remap on hand
if get(g:, 'tol_omgfixthekeysgoddamn', 0)
    map   <   $    |    imap  <   $
    map   >   ~    |    imap  >   ~
    map   ¨   ^    |    imap  ¨   ^
    map   ©   |
		imap  ©   |
    map   £   /    |    imap  £   /
    map   ”   '    |    imap  ”   '
endif
"}}}
noremap  , ;| "straighten out ;/, behaving opposite to n/N on Swedish keyboards, direction-wise. Regular press should go forward, shifted backwards, ffs.
noremap  ; ,| "sadly bc we have to use noremap (to avoid circular fuckery) this also needs to be done per plugin, for eg Sneak etc.
"}}}


nnoremap <Up> 					{|    nnoremap <Down> 				}| 				"make arrows useful!: move up/down to line with whitespace
nnoremap <S-Left> 			[{|   nnoremap <S-Right> 			]}
map      <Leader>5 		  %| 				"faster than shift-5 to match pair. better would be home row shift.. anyways nmap so get matchit etcc...
nnoremap          dl    d%|       "delete till other side of eg (), even quicker than d<leader>5. do it so often so...


nnoremap <Leader>cd     :cd %:p:h<CR>:pwd<CR>
nnoremap <Leader>lcd    :lcd %:p:h<CR>:pwd<CR>
nnoremap <Leader>tcd    :tcd %:p:h<CR>:pwd<CR>
nnoremap <Leader>ls     :ls<CR>
" nnoremap <Leader>bp     :bp<CR>|  "figure out other so >b no delayed for fzf buffer list
" nnoremap <Leader>bn     :bn<CR>

"{{{2 					cmdline readline stuffs
cnoremap <C-A>          <Home>| 	 "<C-B> is default, pfft
" cnoremap <C-K>          <C-U>
" cnoremap <C-P>          <Up>
" cnoremap <C-N>          <Down>
" cnoremap <C-Y> 					<C-r>"| 			"how paste from kill at cmdline tho?

inoremap <C-A>          <Home>| 	"readline stuffs
" inoremap <C-E>          <End>| 		"messes c-e to cancel inserted completion, but using esc for that anyways
" inoremap <C-U>        	<C-o>d0| 	"backward-kill-line, doesnt work at EOL, why?
" inoremap <C-Y>        	<C-o>p| 	"yank/paste
" inoremap <C-K> 		     	<C-o>D| 	"kill-line
" noremap <C-A>           0
" nnoremap <C-E>           $

"{{{2 				 WRITE / QUIT
nnoremap <silent><M-Q>  :q<CR>|     "tab-q for :q
nnoremap <silent><Leader><q>  :q<CR>|     "no work because?
" nnoremap <silent>Q      :q<CR>|     "too much muscle memory argh. but try stay away...
" noremap <Leader>r    		:write<CR>|     "basic write fallback for per-ft reload file cmd
noremap <M-w>    				:write<CR>
noremap <M-W>    				:write<CR>
inoremap <M-w>     <C-o>:write<CR>|
nnoremap <M-e>          :edit<CR>
" noremap <M-q>    				:quit<CR>
" inoremap <M-q>     <C-o>:quit<CR>
noremap <M-q><M-a> 		 	:quitall<CR>

map <ScrollWheelRight>  zl|            "make a neovim issue: this is not a workaround, when scrolling
map <ScrollWheelLeft>   zh|            "oher window than the focused will send scroll events to that and <C-Y> to other
" {{{2   			 USE HJKL FOR ALL THE MOVES. ALLLL THE MOVES!!!!
let g:proper_tmux_navigator_disable_when_zoomed =1
if has('nvim')
	" tnoremap  <Esc><Esc>	<C-\><C-n>|				"easier exit insert mode, but only on double press
	tnoremap  <Esc>	      <C-\><C-n>|				"esc-esc so annoying with fzf etc, but this ought bring other shite hmm
	" tnoremap  jk					<C-\><C-n>|				"easier exit terminal illness. annoying when using ranger through built-in...
endif

nnoremap <Leader>min 		<C-w>1<BAR>|"minimize current window...
nnoremap <Leader>mn 		:call WindowRotate()<CR>
nmap  <Leader>w					<Plug>(choosewin)

"}}}

"{{{1 				KEY BINDINGS - LEADER/MACRO

"{{{2         SURROUND WORDS SHORTCUTS
nmap <Leader>y 				ysiw| 								  "add surround word shortcut. all these need map, not nore{{{
nmap <Leader>yl       ys$}a<CR><C-c>$i<CR><Esc>k>>$| "wrap rest of line in brackets
" nmap <Leader>y2 			ysiW"| 						      "surround "quotes"
nmap <Leader>y2 			ysiw"| 						      "surround "quotes"
nmap <Leader>y5 			ys%)| 						      "surround ([thing] with-parens)
nmap <Leader>y7 			ysiW]| 						      "surround [brackets]
nmap <Leader>y8 			ysiW)| 						      "surround (paranthesis)
nmap <Leader>y9 			ysiW}| 						      "surround {braces}
vmap <Leader>1				S<BAR>
vmap <Leader>2				S"
vmap <Leader>7				S]
vmap <Leader>8				S)|   vmap <Leader>b				Sb
vmap <Leader>9				S}|   vmap <Leader>b        SB
"}}}

nnoremap <silent><M-Y>        :let @"=@".getline('.')<CR>|        "append yank to existing unnamed register
nnoremap <Leader>sw						:set wrap!<CR>|					"wrap toggle
nnoremap <Leader><Leader>sw 	:windo set wrap!<CR>| 	"all wrap toggle

" nnoremap <leader>z1 	:<C-u>call ScrollToPercent(20)<CR>
" nnoremap <leader>z2 	:<C-u>call ScrollToPercent(50)<CR>
" nnoremap <leader>z3 	:<C-u>call ScrollToPercent(80)<CR>

function! ToggleBool()
  let a:input = expand('<cword>')
  if a:input =~ 'true'
    let a:input = 'false'
  elseif a:input =~ 'false'
    let a:input = 'true'
    
  elseif a:input =~ '0'
    let a:input = '1'
  elseif a:input =~ '1'
    let a:input = '0'
    
  elseif a:input =~ 'yes'
    let a:input = 'no'
  elseif a:input =~ 'no'
    let a:input = 'yes'
    
  elseif a:input =~ 'on'
    let a:input = 'off'
  elseif a:input =~ 'off'
    let a:input = 'on'
    
  elseif a:input =~ 'enabled'
    let a:input = 'disabled'
  elseif a:input =~ 'disabled'
    let a:input = 'enabled'
  endif
  "then put in register and paste, or can we put in place?
	" normal! viwp
	" replace()
endfunction
" nnoremap <Leader>tb 	:call ToggleBool()<CR>
"
" {{{2 				SPLIT AND MAXIMIZE
" nnoremap <Leader>m  	:wincmd _<CR>| 							"
nnoremap <Leader>mh 	:wincmd h<CR>:wincmd _<CR>| "maximize window left
nnoremap <Leader>mk 	:wincmd k<CR>:wincmd _<CR>| "maximize window above
nnoremap <Leader>mj		:wincmd j<CR>:wincmd _<CR>| "maximize window below
nnoremap <Leader>ml		:wincmd l<CR>:wincmd _<CR>| "maximize window right
nnoremap <Leader>qh   :wincmd h<CR>:q<CR>| "close to left
nnoremap <Leader>qk   :wincmd k<CR>:q<CR>| "close above
nnoremap <Leader>qj   :wincmd j<CR>:q<CR>| "close below
nnoremap <Leader>ql   :wincmd l<CR>:q<CR>| "close to right
nmap <Leader>sh  		 	:leftabove  vnew<CR>| "open windows. change from new/vnew to sp/vsp?
nmap <Leader>sl  			:rightbelow vnew<CR>
nmap <Leader>sk 			:leftabove   new<CR>
nmap <Leader>sj   		:rightbelow  new<CR>
nmap <Leader>SH 			:topleft   	vnew<CR>
nmap <Leader>SL				:botright  	vnew<CR>
nmap <Leader>SK  		 	:topleft  	 new<CR>
nmap <Leader>SJ  			:botright 	 new<CR>
nmap <Leader>0 				<C-w>=| 							"equalize windows
nmap <Leader>8 				:vertical resize 84<CR>| 	"make window 80col wide XXX needs to check for numbercolumn and shit }}}
function! StartAutoWrite()
  augroup AutoWrite | autocmd!
    autocmd TextChanged,TextChangedI <buffer> silent write
    " no auto write on undo plz, how?
  augroup END
endfunction
nnoremap <Leader>aw   call StartAutoWrite()<CR>

cnoremap hg 					helpgrep

nnoremap <Leader>vg  	V`]| 									"Select pasted text/to last jump
nnoremap <Leader>a'   :Rg <C-r><C-w>|       "search

function! FindReplace(bang, search, replace) " Search for current word and replace with given text for files in arglist.
  let flag = 'ge'
  if !a:bang | let flag .= 'c' | endif
  let replace = escape(a:replace, '/\&~')
  execute 'argdo %s/' . a:search . '/' . replace . '/' . flag | update
endfunction
function! Replace(bang, replace) " Search for current word and replace with given text for files in arglist.
  let a:search = '\<' . escape(expand('<cword>'), '/\.*$^~[') . '\>'
  call FindReplace(a:bang, a:search, a:replace)
endfunction
command! -nargs=1 -bang Replace :call FindReplace(<bang>0, <q-args>)
vnoremap <Leader>rep :call FindReplace(0, GetVisual(), input('Replace: '))


nnoremap <silent><Leader><Leader>q   :botright copen 20<CR>:se winfixheight<CR>| 	"quickfix across bottom
nnoremap <silent><Leader><Leader>l   :lopen 15<CR>|					"loclist bottom current window
nnoremap <Leader>x 		               :Sayonara!<CR>| 			"same as old "close buffer leave window" but via more robust plugin
nnoremap <LocalLeader>x 		         :let save_cursor = getpos(".")<CR>bx<Esc>k:call setpos('.', save_cursor)<CR>


nnoremap <Leader>!!		:exec '!'.getline('.')<CR>| "exec line under cursor in shell

nnoremap <silent><Leader>d 		:call DuplicateLine()<CR>k:Commentary<CR>j| 	"duplicate line, comment prev. retaining cursor pos and last yank...
nnoremap <silent><Leader>D 		:call DuplicateLine()<CR>| 									  "duplicate line
" nnoremap <silent><Leader>o 		:call Stay(v:true)<CR>oo<BS><Esc>:call Stay(v:false)<CR>|   "insert empty line, correctly indented
nnoremap <silent><Leader>o 		:call Stay(v:true)<CR>oo<BS><Esc>:call Stay(v:false)<CR>|   "insert empty line, correctly indented
nnoremap <silent><Leader>O 		:call Stay(v:true)<CR>Oo<BS><Esc>:call Stay('col')<CR>j|   "insert empty line, correctly indented


" let g:fancy_o_cmd = 'oo<BS><Esc>'
" let g:fancy_O_cmd = 'Oo<BS><Esc>'
" nnoremap <silent><Leader>o 		:call StayingPut(g:fancy_o_cmd)<CR>|   "insert empty line, correctly indented
" nnoremap <silent><Leader>O 		:call StayingPut(g:fancy_O_cmd)<CR>|   "insert empty line, correctly indented
" nnoremap <silent><Leader>o 		:call StayingPut("oo\<BS>\<Esc>")|   "insert empty line, correctly indented
" nnoremap <silent><Leader>O 		:call StayingPut("Oo\<BS>\<Esc>")|   "insert empty line, correctly indented

nnoremap <Leader>ju 		:V jumps<CR>| 					"list previous positions
nnoremap <Leader>ch 		:V changes<CR>
nnoremap <Leader>ms 	  :V messages<CR>G

nnoremap <Leader>ve		  :if &ve=='all'<BAR>set ve=block,onemore<BAR>else<BAR>set ve=all<BAR>endif<CR>
vmap <C-r>		 				<C-c>:%s/<c-r>=GetVisual()<CR>//g<left><left>|"replace all instances of selected text (escape-safe)


noremap <Leader>BG		:if &bg == 'dark'<BAR>set bg=light<BAR>else<BAR>set bg=dark<BAR>endif<CR>
noremap <Leader>gbg		:if &bg == 'dark'<BAR>set bg=light<BAR>else<BAR>set bg=dark<BAR>endif<CR>
" we'll see which wins

"{{{2 				UTILITY AND MISC
nnoremap <silent><Leader>rp   :RainbowParentheses<CR>:call SetupRainbowParensHighlights()<CR>


nnoremap <Leader>co 	:call CaptureOutput('')<left><left>|"yay very nice, show output from something in a new split...
nnoremap <Leader>map 	:call CaptureOutput('map')<CR>3"_dd:Meta<CR>:q<CR>| "get curr map in new split, start Meta filtering. but fzf :Maps is better prob tbh, just customize it a bit...
nnoremap <Leader>syn 	:call ShowSyntaxColors()<CR>
nnoremap <Leader>pro 	:call TestPerformance()<CR>| 				"start :profile, press again to stop

" should just filter the redefinition error and show rest. always forget all errors are supressed when havent worked on cfg in a long time...
" nmap <Leader>vr	:try<BAR>call ReloadVimRc()<BAR>catch /^Vim\%((\a\+)\)\=\(:E127\|:E122\)/<BAR>endtry<CR>| 		"manually reload vimrc using helper wrapper fixup, and catching function redefinition error but passing others through
nnoremap <Leader>vr	  :so $MYVIMRC<CR>

nnoremap <Leader>sss 	:syntax sync fromstart<CR>|					"fix when hl bugs out
nnoremap <Leader>sup  :silent! call ReloadVimRc()<BAR>edit<BAR>syntax off<BAR>syntax enable<CR>| "reload vimrc/syntax files and ensure any new syntax is actually applied....


"{{{2 				DIFF SPECIFIC MAPPINGS
function! SetupDiffMappings() "no way to filter actual autocmd?
	if !&diff | return | endif
	map <Leader>1 	:diffget 1<CR>|  "get from LOCAL
	map <Leader>2 	:diffget 2<CR>|  "get from BASE
	map <Leader>3 	:diffget 3<CR>|  "get from REMOTE
	map ,1 	:diffget LO<CR>|  "get from LOCAL
	map ,2 	:diffget BA<CR>|  "get from BASE
	map ,3 	:diffget RE<CR>|  "get from REMOTE
	set foldcolumn=0
endfunction
" augroup DiffMappings | autocmd!
" 	autocmd FilterWritePost * call SetupDiffMappings()
" augroup END

if &diff
  call SetupDiffMappings()
endif

nnoremap <Leader>mm 	  ciw<C-R>=<C-R>"| 								"math: n shit


" nmap ,<CR>      :.Twrite<CR>
" nmap g,<CR>     :%Twrite<CR>
" vmap ,<CR>      :Twrite {last}<CR>

" nmap ,<CR>      :call VimuxSendText('Enter')<CR>
" nmap <Leader>,. :VimuxRunLastCommand<CR>
" function! VimuxSlime()
"   call VimuxSendText(@v)
"   call VimuxSendKeys('Enter')
" endfunction
" vmap <silent> ,cp    "vy :call VimuxSlime()<CR>| "If text is selected, save it in the v buffer and send that buffer it to tmux
" nmap          ,cp,vcp    vaf,v|  " Select current paragraph and send it to tmux
" nmap ,e :call VimuxSendText("(pst)")<BAR>call VimuxRunCommand('(pst)')


"{{{1 				 KEY BINDINGS - FILETYPE SPECIFIC

"{{{2 				 CLOJURE REPL MESS-FEST

function! ClojureCommentForm()
  "go to beginning of form
  normal! vafo<Esc>
  "check characters before form
  normal! <Left><Left>
  normal! :let g:before =<C-r><C-w><CR>
  echo g:before
endfunction

let g:iced#nrepl#auto#does_switch_session =v:true "switch clj/cljs session on winenter
let g:iced#debug#value_max_length         =200  "defautl -1 which sounds pot scary
let g:iced#refactor#prefix_rewriting      =v:true "prefix-form in clean-ns. as long as deals with cljs properly?
let g:iced_enable_auto_linting            =v:true
let g:iced#lint#use_virtual_text          =v:true
let g:iced_enable_auto_indent             =v:true
let g:iced#clojuredocs#use_clj_docs_on_cljs =v:true  "mostly the same so...
let g:iced#popup#time =60000 "time before virtualtext hides. does -1 or 0 work?
" let g:iced#popup#time =-1 "time before virtualtext hides. does -1 or 0 work?
" 
function! ClojureAutoCmds()
  augroup ClojureAutoFormat | autocmd!
    " autocmd InsertEnter,InsertLeave,TextChanged * silent! IcedFormat<CR>
    " autocmd InsertEnter,InsertLeave * silent! IcedFormat<CR>
    " autocmd TextChanged * silent! IcedFormat<CR>
    " prob overkill haha
  augroup END
endfunction


function! ClojureMaps()
  augroup ClojureAutoCmds | autocmd!
    " autocmd InsertLeave clojure silent IcedFormat
    " autocmd BufWritePost *.css  touch cwd main.css...
  augroup END


  " CONJURE
  nmap <Leader>cc  :ConjureShadowSelect app-dev<CR>
  " nmap gh          :call vim.lsp.buf.hover()<CR>

  " FIREPLACE
  " nmap <Leader>r          :w<CR>:Require<CR>| 		"reload clojure in REPL
  " " nmap <Leader>r          :w<CR>cpr| 		"reload clojure in REPL and run tests and also fuck up layout??
  " nmap <Leader>R          :wa<CR>:Require!<CR>|   "reload all
  " nmap <Leader>l          :Last<CR>| 		          "open output of last eval in preview
  " nmap <Leader>k          :Doc<CR>|               "hmm
  " noremap <Leader>ea :silent! %Eval<CR>:Last!<CR>
  " noremap <Leader>cp      :silent! Eval<CR>:Last!<CR>
  " nmap cr              <Plug>FireplaceCountPrint| "til macbook p key gets fixed
  " nma <Leader>cv  :CljEval (shadow/repl :gcf)<CR>
  " nma <LocalLeader>ccp     :ConjurePiggieback (do (require 'figwheel-sidecar.repl-api) (figwheel-sidecar.repl-api/cljs-repl))<CR>
  " nma <LocalLeader>ccp     :ConjurePiggieback (do (require 'figwheel-sidecar.repl-api) (figwheel-sidecar.repl-api/start-figwheel!) (figwheel-sidecar.repl-api/cljs-repl))<CR>
  " nma <Leader>ccs :CljEval (do (require 'figwheel-sidecar.repl-api) (figwheel-sidecar.repl-api/start-figwheel!) (figwheel-sidecar.repl-api/cljs-repl))<CR>
  " nma <Leader>cg  :CljEval (do (user/go) (user/cljs-repl))<CR>
  " nmap <Leader>cr              <Plug>FireplaceCountPrint| "til macbook p key gets fixed
  " nmap gd                 :Conjure <C-r><C-w><CR>| 	"Jump to def for given symbol (so need to switch this...).
  " nmap <Leader>gd         :Dsplit <C-r><C-w><CR>| "Jump to def for given symbol, in split
  " nmap <Leader>.          cqc<Esc>k<CR>|        "hacky way to rerun last eval
  " nmap cpl                :Eval<CR>|            "eval outermost form for line (cpp inner)
  " nmap <Leader><Leader>e  :Eval!<CR>|           "eval/replace outermost form for line
  " nmap <Leader>E          :Eval!<CR>jyafukp|    "eval/replace outermost form for line, restore curr and paste above
  " nmap <Leader>c          c!!|                  "eval/replace innermost form
  " nmap <Leader><Leader>c  c!!yyup|              "eval innermost form, paste below
  
  "ICED
  " nmap <Leader>K          :IcedClojureDocsOpen<CR>
  " " nmap <Leader>gq         ,8<Esc>ds)|           "hacky way to format form lol, til sort cljfmt...
  " " nmap <Leader>gq         ysaf)ds)|           "hacky way to format form lol, til sort cljfmt...
  " nmap <Leader>gq         ++|           "nvm use ++ haha
" " :IcedCljsRepl (figwheel-sidecar.repl-api/repl-env)
  " " nma <Leader>cci :IcedCljsRepl (do (require 'figwheel-sidecar.repl-api) (figwheel-sidecar.repl-api/cljs-repl))<CR>
  " " nma <Leader>cci :IcedCljsRepl (do (require 'figwheel-sidecar.repl-api) (figwheel-sidecar.repl-api/repl-env))<CR>
  " nmap <silent>gd        :IcedDefJump<CR>| 	"Jump to def for given symbol (so need to switch this...).
  " nmap     <Leader>cci   :IcedConnect<CR>:IcedStartCljsRepl figwheel-sidecar<CR>
  " nmap     <Leader>ci    :IcedConnect<CR>
  " nmap     <Leader>cljs  :IcedStartCljsRepl figwheel-sidecar<CR>
  " nmap     <Leader>cra   :IcedRequireAll<CR>
  " " nma <Leader>cci :IcedStartCljsRepl<CR>| "uses defaul.t whoops apparently not
  " " nmap      <Leader>cr   <Plug>(iced_connect)
  " nmap <silent><Leader>cp   :IcedCommandPalette<CR>
  " nmap      <Leader>ei   <Plug>(iced_eval)<Plug>(sexp_inner_element)
  " nmap      <Leader>ea   <Plug>(iced_eval)<Plug>(sexp_outer_list)
  " nmap      <Leader>et   :IcedEvalOuterTopList<CR>
  " nmap      <Leader>es   :IcedEvalLastOuterTopList<CR>
  " nmap      <Leader>em   :IcedEvalAtMark<CR>
  " vmap      <Leader>ee   :IcedEvalVisual<CR>
  " " nmap      <Leader>et   <Plug>(iced_eval_outer_top_list)
  " nmap      <Leader>er   <Plug>(iced_eval_repl)<Plug>(sexp_outer_top_list)
  " nmap      <Leader>en   <Plug>(iced_eval_ns)
  " vmap      <Leader>ee   <Plug>(iced_eval_visual)
  " vmap      <Leader>er   <Plug>(iced_eval_repl_visual)
  " nmap      <Leader>ep   <Plug>(iced_print_last)
  " " nmap      <Leader>ir   <Plug>(iced_require)
  " nmap      <Leader>r   <Plug>(iced_require)
  " nmap      <Leader>R   <Plug>(iced_require_all)
  " nmap      <Leader>cru   <Plug>(iced_undef)
  " nmap      <Leader>eM   <Plug>(iced_macroexpand_outer_list)
  " nmap      <Leader>c1m   <Plug>(iced_macroexpand_1_outer_list)
  " " nmap      <Leader>tt   <Plug>(iced_test_under_cursor)
  " " nmap      <Leader>tl   <Plug>(iced_test_rerun_last)
  " " nmap      <Leader>ts   <Plug>(iced_test_spec_check)
  " " nmap      <Leader>to   <Plug>(iced_test_buffer_open)
  " " nmap      <Leader>tn   <Plug>(iced_test_ns)
  " " nmap      <Leader>tp   <Plug>(iced_test_all)
  " " nmap      <Leader>tr   <Plug>(iced_test_redo)
  " nmap      <Leader>ss   <Plug>(iced_stdout_buffer_open)
  " " nmap      <Leader>sl   <Plug>(iced_stdout_buffer_clear)
  " nmap      <Leader>sq   <Plug>(iced_stdout_buffer_close)
  " nmap      <Leader>crcn  <Plug>(iced_clean_ns)
  " nmap      <Leader>crca  <Plug>(iced_clean_all)
  " nmap      <Leader>craa  <Plug>(iced_add_arity)
  " nmap      <Leader>cram  <Plug>(iced_add_missing)
  " nmap      <Leader>cran  <Plug>(iced_add_ns)
  " nmap      <Leader>crtf  <Plug>(iced_thread_first)
  " nmap      <Leader>crtl  <Plug>(iced_thread_last)
  " nmap      <Leader>cref  <Plug>(iced_extract_function)
  " nmap <silent>     <Leader>crml  :IcedMoveToLet<CR>
  " nmap <silent>     gq            :IcedFormat<CR>
  " " nmap      <Leader>K     <Plug>(iced_popup_document_open)
  " nmap      <Leader>,gb   <Plug>(iced_document_open)
  " nmap      <Leader>,gs   <Plug>(iced_popup_source_show)
  " nmap      <Leader>,gS   <Plug>(iced_source_show)
  " nmap      <Leader>,gk   <Plug>(iced_clojuredocs_open)
  " nmap      <Leader>,hh   <Plug>(iced_command_palette)
  " nmap      <Leader>bn   <Plug>(iced_browse_related_namespace)
  " nmap      <Leader>bs   <Plug>(iced_browse_spec)
  " nmap      <Leader>bt   <Plug>(iced_browse_test_under_cursor)
  " nmap      <Leader>br   <Plug>(iced_browse_references)
  " nmap      <Leader>bd   <Plug>(iced_browse_dependencies)
  " nmap      <Leader>gd   <Plug>(iced_def_jump)
  " " nmap      <C-t>        <Plug>(iced_def_back)
  " " nmap      <Leader>jn   <Plug>(iced_jump_to_next_sign)
  " " nmap      <Leader>jN   <Plug>(iced_jump_to_prev_sign)
  " nmap      <Leader>jl   <Plug>(iced_jump_to_let)
  " nmap      <Leader>dtl  <Plug>(iced_list_tapped)
  " nmap      <Leader>dtc  <Plug>(iced_clear_tapped)
  " " nmap      <Leader>*    <Plug>(iced_grep)
  " " nmap      <Leader>/    :<C-u>IcedGrep<Space>
  " nmap      ==           <Plug>(iced_format)
  " nmap      =G           <Plug>(iced_format_all)

  " nmap ,tr  yaf:Eval (clojure.tools.trace/trace <C-r>")<CR>
  " nmap ,tv     :Eval (clojure.tools.trace/trace-vars <C-r><C-w>)<CR>
  " nmap ,uv     :Eval (clojure.tools.trace/untrace-vars <C-r><C-w>)<CR>
  " nmap ,tn     :Eval (clojure.tools.trace/trace-ns <C-r><C-w>)<CR>|   "fix grab ns for curr file?
  " nmap ,un     :Eval (clojure.tools.trace/untrace-ns <C-r><C-w>)<CR>| "fix grab ns for curr file?
  " nmap ,tf  yif:Eval (clojure.tools.trace/trace-forms <C-r>")<CR>|    "hmm
  " <Plug>clj_repl_enter.
  " <Plug>clj_repl_eval.
  " <Plug>clj_repl_hat.
  " <Plug>clj_repl_Ins.
  " <Plug>clj_repl_uphist.
  " <Plug>clj_repl_downhist.
  " nmap ,uf :Eval (untrace-ns <C-r><C-w>)<CR>| "fix grab ns for curr file?

  "nmap <Leader>df   ysaf)adef <Esc>yafu| "make def from let, ready to paste
  "nmap <Leader>le   ysaf]a <Esc>ysaf)alet <Right>| "make let

  "nmap <Leader>s 	  cpiw|                       "print value of symbol under cursor
  "nmap <Leader>sr	  :Source <C-R><C-W><CR>|     "show source of fn under cursor
  "" nmap ,cpp         yaf:Eval (wa )<left><C-R>"<CR>|   "wrap quil call in with-applet... already sorted

  "nmap <M-->        (i#_<Esc>l|   "comment out form. Expand so can find and remove if already is...
  "" nmap \u2030        (i#_<Esc>l|   "comment out form. Expand so can find and remove if already is...
  "nmap ,-           lbi#_<Esc>l|            "comment out symbol even in middle of word, works even if 1char
  "nmap ,,-          lbi#_<Esc>lw,-|            "comment out symbol even in middle of word, works even if 1char
  "" nmap <M-->        b<Esc>i#_<Right><Esc>|   "comment out form. Expand so can find and remove if already is...
  "" nmap ,<M--> ^<M-->w<M-->|  "comment out let
  "nmap ,<M-->       ^i#_<Esc>lwi#_<Esc>l|  "comment out let

  "" vmap <silent><CR>         :Eval <C-r>=GetVisual()<CR><CR>|"eval selected...
  "vmap <silent><Leader><CR> :Eval! <C-r>=GetVisual()<CR><CR>|"eval/replace selected...
  "" nmap <M-CR>       :let save_cursor = getpos(".")<CR>cqc<Esc>k:call setpos('.', save_cursor)<CR>|  "even better if also restores cursorpos
  "nmap <silent><M-CR>       :call KeepCursor('cqc<Esc>k')<CR>|  "even better if also restores cursorpos
  "" nmap <Leader>cw   cqiwysiw)<CR>|    "run word as fn (so only useful if takes no args)
  "nmap ,fn   yiwcqp(<C-r>")<CR>|    "run word as fn (so only useful if takes no args)
  "nmap ,re          :Eval (do (mount.core/stop #'<C-r><C-w>) (mount.core/start #'<C-r><C-w>))<CR>
  "nmap ,mn          :Eval (mount.core/stop #'<C-r><C-w>)<CR>
  "nmap ,mf          :Eval (mount.core/start #'<C-r><C-w>)<CR>
  ""refactor
  "nmap crm          <Plug>RefactorResolveMissing
  "nmap ccf          <Plug>CiderCountFormat|       "format innermost
  "" nmap rF           <Plug>CiderFormat|            "format buffer
  "nmap cff          <Plug>CiderFormat|            "format buffer
  "nmap cfs          <Plug>RefactorFindSymbol
  "nmap ccn          <Plug>RefactorCleanNs
  "nmap cud          <Plug>CiderUndef|             "symbol/ns

  ""AFTERGLOW
  "nmap ,V           :Eval (tolglow.util/avar <C-r><C-w>)<CR>| "show value of afterglow show var
  "nmap ,v           :Eval (tolglow.util/value <C-r><C-w>)<CR>| "get value for symbol
  "nmap ,vf          yaf:Eval (tolglow.util/value <C-r>")<CR>| "eval form, then evaluate resulting param with *show*
  "nmap <silent>,rc	:w<CR>:Require<CR>:Eval (tolglow.setup/cue-pages)<CR> | 		"reload clojure in REPL
  "nmap <silent>,ce  :Eval (tolglow.setup/cue-pages)<CR>

  "nmap <Leader>det    ,-hhitolglow.debug/det<Space><Esc>| "insert debug-let


  nmap <Leader>pai	:let g:parinfer_mode="indent"<CR>
  nmap <Leader>pap	:let g:parinfer_mode="paren"<CR>
  nmap <Leader>paf	:let g:parinfer_mode="off"<CR>
  
  
  " nmap <silent> ,e    :call VimuxRunCommand('(pst)')<CR>
" au CmdwinEnter *				noremap	 <buffer><M-CR>			  <CR>q:
  " nmap <Leader>ma
  " augroup cljCmdWin | au!
  "   au CmdwinEnter *	noremap	<buffer><M-CR>	:let save_cursor = getpos(".")<CR>cqc<Esc>k:call setpos('.', save_cursor)<CR>|  "even better if also restores cursorpos
  "   au CmdwinEnter *	nmap	<buffer><CR> <CR>
  " augroup END
endfunc"}}}

function! CppMaps() 
  " like, toggle const n shit idunno silly idea

endfunction

function! HelpMaps() 
  nmap	<buffer><nowait> d 	        <C-D>|  "down. <nowait> so no impact from other d maps like ds vim-surround
  nmap	<buffer>         u          <C-U>|  "up     above trick prob good in other circumstances too! always new discoveries heh

  nmap	<buffer>         b          <C-B>|  "page up
  nmap	<buffer>         f          <C-F>|  "page down

  nmap	<buffer>         o          <C-O>|  "back
  nmap	<buffer>         i          <C-I>|  "forward
  nmap	<buffer>        <Esc><Esc>	:q<CR>|   "close window and return to latest
  nmap	<buffer>        <CR>        <C-]>|  "follow link
  " nmap		 <buffer><Space>			<Plug>proper_smooth_d
  " nmap		 <buffer><S-Tab>			<Plug>proper_smooth_u
endfunction

function! Expand(exp) abort
    let l:result = expand(a:exp)
    return l:result ==# '' ? '' : "file://" . l:result
endfunction

function! QfMaps() 
  " nnoremap <silent><buffer>o            :PreviewQuickfix<CR>
  nnoremap <silent><buffer>O            :pclose<CR>
  nnoremap <silent><buffer>q            :q<CR><C-W>w|   "close window and return to latest
  noremap	 <silent><buffer><Esc><Esc>		:q<CR><C-W>w|   "close window and return to latest
  "|   "double esc in normal closes
endfunction
"Language Client Server completion thingy mapping yooe
function! LanguageClientMaps() abort      "{{{
  if !exists(':LanguageClientStart') | return | endif
  nnoremap <silent> gc          :call LanguageClient_contextMenu()<CR>
  nnoremap <silent> gh          :call LanguageClient#textDocument_hover()<CR>
  " nnoremap <Leader>k 	        :call LanguageClient_textDocument_hover()<CR>
  nnoremap <silent> <Leader>gd 	:call LanguageClient#textDocument_definition()<CR>

  " nnoremap <silent> gd        :call LanguageClient#textDocument_definition()<CR>
  nnoremap <silent> gtd 	      :call LanguageClient#textDocument_typeDefinition()<CR>
  nnoremap <silent> <Leader>gi 	:call LanguageClient#textDocument_implementation()<CR>
  nnoremap <silent> gr          :call LanguageClient#textDocument_references()<CR>

  nnoremap <silent> gs          :call LanguageClient#textDocument_documentSymbol()<CR>

  nnoremap <Leader>re           :call LanguageClient#textDocument_rename()<CR>

  nnoremap <Leader>lcn 	        :LanguageClientStart<CR>
  nnoremap <Leader>lcf 	        :LanguageClientStop<CR>
  set formatexpr=LanguageClient_textDocument_rangeFormatting()
  " set formatexpr=LanguageClient#textDocument_rangeFormatting_sync()
  nnoremap <silent> crcc :call LanguageClient#workspace_executeCommand('cycle-coll', [Expand('%:p'), line('.') - 1, col('.') - 1])<CR>
  nnoremap <silent> crth :call LanguageClient#workspace_executeCommand('thread-first', [Expand('%:p'), line('.') - 1, col('.') - 1])<CR>
  nnoremap <silent> crtt :call LanguageClient#workspace_executeCommand('thread-last', [Expand('%:p'), line('.') - 1, col('.') - 1])<CR>
  nnoremap <silent> crtf :call LanguageClient#workspace_executeCommand('thread-first-all', [Expand('%:p'), line('.') - 1, col('.') - 1])<CR>
  nnoremap <silent> crtl :call LanguageClient#workspace_executeCommand('thread-last-all', [Expand('%:p'), line('.') - 1, col('.') - 1])<CR>
  nnoremap <silent> crml :call LanguageClient#workspace_executeCommand('move-to-let', [Expand('%:p'), line('.') - 1, col('.') - 1, input('Binding name: ')])<CR>
  nnoremap <silent> cril :call LanguageClient#workspace_executeCommand('introduce-let', [Expand('%:p'), line('.') - 1, col('.') - 1, input('Binding name: ')])<CR>
  nnoremap <silent> crel :call LanguageClient#workspace_executeCommand('expand-let', [Expand('%:p'), line('.') - 1, col('.') - 1])<CR>
  nnoremap <silent> cram :call LanguageClient#workspace_executeCommand('create-missing-libspec', [Expand('%:p'), line('.') - 1, col('.') - 1])<CR>
endfunction "}}}

" function! CoCMaps() abort
"   " nnoremap <silent> gc          :call LanguageClient_contextMenu()<CR>
"   nnoremap <silent> gh          :call CocAction('hover')<CR>
"   nnoremap <silent> <Leader>gd 	:call textDocument_definition()<CR>
"   nnoremap <silent> gtd 	      :call typeDefinition()<CR>
"   nnoremap <silent> <Leader>gi 	:call implementation()<CR>
"   nnoremap <silent> gr          :call references()<CR>
"   nnoremap <silent> gs          :call textDocument_documentSymbol()<CR>

" endfunction

augroup PerFileTypeBindings | autocmd!
" test, add generic syntax-based complete omnifunc _only if no other provided_
" au FileType *			if &omnifunc == '' | 	setlocal omnifunc=syntaxcomplete#Complete |	endif

au FileType clojure     call ClojureMaps()
au FileType javascript	nnoremap <silent><buffer>gb		:TernDef<CR>
" au FileType $LSP_FTS    call LanguageClientMaps()
" au FileType cpp,ino     nmap	 <Leader>r	:wa<CR>:Nuake<CR><C-P><CR><Esc><Esc><C-w>p| 		"make pio
" au FileType cpp,ino     nmap	 <Leader>ch	"toggle between .cpp and .h files...
" au FileType cpp,ino     nmap	 <Leader>str	?Exception<CR>me/<<<stack<<</e<CR>y'e:new<CR>P:w! exception<CR>:%!fish -c 'esp_trace d1_mini'<CR>:set syn=cpp<BAR>wincmd p<CR>| 		"hacky fix exception
" au FileType cpp,ino     nmap	 <Leader>str	?Exception<CR>me/<<<stack<<</e<CR>y'e<C-W>k:b exception<CR>P:w ~/Documents/CODE/MICRO/projects/artnet-ESP/exception<CR>:%!fish -c 'esp_trace d1_mini'<CR>:set syn=cpp<BAR>wincmd p<CR>| 		"hacky fix exception
" au FileType c,cpp       nnoremap <buffer>gd     :<C-u>call ncm2_pyclang#goto_declaration()<CR>
au FileType tmux				nnoremap <buffer><M-w>	:w<BAR>call system('sleep 0.1; tmux source ~/.config/tmux/tmux.conf; tmux display-message reloaded')<CR>| "auto-source tmux.conf when writing to it. sleep bc guess write sometimes doesnt come through properly heh

au FileType vim         vnoremap <CR>           :<C-U>execute join(getline("'<","'>"),'<BAR>')<CR>| "eval current selection vimscript
au FileType man		      call HelpMaps()
au FileType help    	  if &buftype == 'help' | call HelpMaps() | endif
" cant have <CR> with qf, fucks jumping
" au FileType qf          silent unmap <Buffer><CR>
au FileType help        wincmd L | vertical resize 79 | set bufhidden=unload
au FileType qf          call QfMaps()
" au FileType qf          nnoremap <silent><buffer>o    :PreviewQuickfix<CR>
" au FileType qf          nnoremap <silent><buffer>O    :PreviewClose<CR>
" au FileType qf          nnoremap <silent><buffer>q    :wincmd q<CR>
" au FileType qf				  noremap	 <buffer><Esc><Esc>		:q<CR>|   "double esc in normal closes
au CmdwinEnter *				noremap	 <buffer><Esc><Esc>		:q<CR>|   "double esc in normal closes
au CmdwinEnter *				noremap	 <buffer><M-CR>			  <CR>q:

augroup END 

" cnoremap jk             <Esc>


":[range]Execute    Execute text lines as ex commands.  Handles |line-continuation|.
" The same can be achieved via "zyy@z (or yy@" through the unnamed register); but there, the ex command must be preceded by a colon (i.e. :ex)
command! -bar -range Execute silent <line1>,<line2>yank z | let @z = substitute(@z, '\n\s*\\', '', 'g') | @z
" [count]<Leader>e  Execute current [count] line(s) as ex commands, then {Visual}<Leader>e jump to the following line (to allow speedy sequential execution of multiple lines).
" prob just for vim files eh heh
nnoremap <silent> <M-E> :Execute<Bar>execute 'normal! ' . v:count1 . 'j'<CR>
" xnoremap <silent> <M-E> :Execute<Bar>execute 'normal! ' . v:count1 . 'j'<CR>
" xnoremap <silent> <M-E> :Execute<Bar>execute 'normal! ' . v:count1<CR>gv
xnoremap <silent> <M-E> :Execute<Bar>execute 'normal! ' . v:count1<CR>gv
" combine w getvisual...
" nnoremap <silent> <Leader>ex :Execute<Bar>execute 'normal! ' . v:count1 . 'j'<CR>
" xnoremap <silent> <Leader>ex :Execute<Bar>execute 'normal! ' . v:count1 . 'j'<CR>

" {{{1				 KEY BINDINGS FOR PLUGINS

" add G in front of random not-so-often things so dont boff up escapetime stuff?
nnoremap <Leader>gpi 			:PlugUpgrade<BAR>PlugClean!<BAR>sleep<BAR>PlugInstall<BAR>sleep<BAR>PlugUpdate<CR>| "vim-plug install+update+upgrade
nnoremap <Leader>GPI 			:PlugInstall<CR>
nnoremap <Leader>LL 			:Lazy update<BAR>Lazy install<CR>


vnoremap <silent><M-CR>		    :EasyAlign<CR>|							"enter does nothing useful in visual anyways
vnoremap <silent><CR>		      :EasyAlign<CR><Space>|							"enter does nothing useful in visual anyways

noremap <Leader>ld            :Linediff<CR>|              "start linediff on region
noremap <Leader>ldf           :LinediffReset<CR>|         "abort linediff

nmap <Leader>ah        <Plug>(ale_hover)
nmap <Leader>adt       <Plug>(ale_go_to_definition_in_tab)
nmap <Leader>ad        <Plug>(ale_go_to_definition)
nmap <Leader>ar        <Plug>(ale_find_references)

nmap <Leader>ap        <Plug>(ale_previous_wrap)|	" adding lh to shake cursor and open folds doesnt seem to work...
nmap <Leader>an        <Plug>(ale_next_wrap)
nmap <Leader>ak        <Plug>(ale_previous_wrap_error)
nmap <Leader>aj        <Plug>(ale_next_wrap_error)

nmap <silent><Leader>dv  :DiffviewOpen<CR>
nmap <silent><Leader>dm  :DiffviewOpen master<CR>
nmap <silent><Leader>dx  :DiffviewClose<CR>
nmap <silent><leader>df  :DiffviewFileHistory %<CR>
nmap <silent><Leader>dF  :DiffviewFileHistory<CR>


"{{{2 				TERM & TErm & term >
nnoremap <silent><Leader>tty	:enew<BAR>Tnew<CR>|	                        "straight
nnoremap <silent><Leader>tth	:leftabove 80vnew<BAR>Tnew<CR>|	"work around first instance erroring...
nnoremap <silent><Leader>ttj	:rightbelow 40new<BAR>Tnew<CR>|	"work around first instance erroring...
nnoremap <silent><Leader>ttk	:leftabove 40new<BAR>Tnew<CR>|	"work around first instance erroring...
nnoremap <silent><Leader>ttl	:rightbelow 80vnew<BAR>Tnew<CR>|	"work around first instance erroring...

" nnoremap <silent><Leader>tf		:TREPLSendFile<CR>
" nnoremap <silent><Leader>tl		:TREPLSendLine<CR>
" vnoremap <silent><Leader>ts		:TREPLSendSelection<CR>
" nnoremap <silent><Leader>tc		:call neoterm#close()<CR>| " hide/close terminal
" nnoremap <silent><Leader>tcc	:call neoterm#clear()<CR>| " clear terminal
" nnoremap <silent><Leader>tk		:call neoterm#kill()<CR>| " kills the current job (send a <c-c>)

nnoremap <silent><Leader>r    :RnvimrToggle<CR>|     "basic write fallback for per-ft reload file cmd
nnoremap <silent><M-R>		    :RnvimrToggle<CR>| "
tnoremap <silent><M-R>		    <C-\><C-n>:RnvimrToggle<CR>| "reuse tmux attach bind

nnoremap <silent><M-T>		    :FloatermToggle<CR>| "
inoremap <silent><M-T>		    <C-o>:FloatermToggle<CR>| "
tnoremap <silent><M-T>		    <C-\><C-n>:FloatermToggle<CR>| "reuse tmux attach bind


nnoremap <silent><M-t>		    :Nuake<CR><Esc>|"quick quaaaack-e
inoremap <silent><M-t>		    <C-O>:Nuake<CR>|"
tnoremap <silent><M-t>		    <C-\><C-n>:Nuake<CR>|"
let g:nuake_position          ="right" "guess format was changed from nr to text
let g:nuake_size              =0.3 "fraction
let g:floaterm_winblend       =25

let g:rnvimr_enable_ex        =1 "replace netrw
let g:rnvimr_enable_picker      =1 "actually use to pick files?
let g:rnvimr_shadow_winblend  =70
let g:rnvimr_border_attr ={'fg': 14, 'bg': -1}
hi! link RnvimrCurses         BruvboxFg3         

let g:rnvimr_layout={
      \ 'relative': 'editor',
      \ 'width': float2nr(round(0.8 * &columns)),
      \ 'height': float2nr(round(0.8 * &lines)),
      \ 'col': float2nr(round(0.1 * &columns)),
      \ 'row': float2nr(round(0.1 * &lines)),
      \ 'style': 'minimal' }
let g:rnvimr_action={
      \  '<C-t>': 'NvimEdit tabedit',
      \  '<C-x>': 'NvimEdit split',
      \  '<C-v>': 'NvimEdit vsplit',
      \  '<C-o>': 'NvimEdit drop',
      \  '<CR>': 'NvimEdit edit',
      \  'gw': 'JumpNvimCwd',
      \  'yw': 'EmitRangerCwd'
      \  }
let g:rnvimr_vanilla=1
" tunmap jk
" hi link FloatermNF BruvboxBg1
hi link FloatermNF Normal
hi link FloatermBorderNF BruvboxBlueSign "guibg=gray guifg=blue



""{{{2				 LANCH DE MAD BARZ
map <Leader>n			  :NERDTreeToggle<CR>|					"
map <Leader>N			  :NERDTreeFocus<CR>|					 "
let NERDTreeMapUpdirKeepOpen			 ='..'

map <Leader><Leader>u		 :UndotreeToggle<CR>|					 "undotree
" nnoremap <Leader>s+ :let w:f=?filetype | setlocal filetype=nowrite | setlocal syntax=w:f<CR>| "unset filetype, keep syntax (eg to get multiple help windows)
nmap <Leader>tb		  :TagbarToggle<CR>
nmap <Leader>st			:Startify<CR>|								 "wah

"{{{2 				INCSEARCH
" map /              		<Plug>(incsearch-forward)
" map ?              		<Plug>(incsearch-backward)
" map g/             		<Plug>(incsearch-stay)
" noremap <silent><expr> z/ 				incsearch#go(<SID>config_fuzzyall())
" noremap <silent><expr> z? 				incsearch#go(<SID>config_fuzzyall({'command': '?'}))
" noremap <silent><expr> zg? 				incsearch#go(<SID>config_fuzzyall({'is_stay': 1}))

"{{{2 				EASYALIGN
xmap 		ga 				<Plug>(LiveEasyAlign)|	" Start interactive EasyAlign in visual mode (e.g. vipga)
nmap 		ga 				<Plug>(EasyAlign)|			" Start interactive EasyAlign for a motion/text object (e.g. gaip)
map <Leader>gat 	:EasyAlign /\t/<CR>|  xmap <Leader>gat 	:EasyAlign /\t/<CR>|	" shortcut to align first tab
map <Leader>gas 	:EasyAlign /\s/<CR>|	xmap <Leader>gas 	:EasyAlign /\s/<CR>|	" first whitespace
map <Leader>gad 	:EasyAlign /\d/<CR>|	xmap <Leader>gad 	:EasyAlign /\d/<CR>|	" first number

"{{{2 					VISUAL MULTI
let g:VM_mouse_mappings =1
" let g:VM_maps = {}
" let g:VM_maps['find next']      ='C-j'
" let g:VM_maps['find previous']  ='C-k'
" let g:VM_maps['goto next']      ='C-j'
" let g:VM_maps['goto previous']  ='C-k'

"{{{2 				GITGUTTER
nmap <Leader>gn            <Plug>(GitGutterNextHunk)
nmap <Leader>gp            <Plug>(GitGutterPreviousHunk)
nmap <Leader>gg            <Plug>(GitGutterPreviewHunk)| 					"look at hunk under cursor in preview window
nmap <Leader>gu            <Plug>(GitGutterUndoHunk)| 					"
nmap <Leader>gs            <Plug>(GitGutterStageHunk)| 					"
" nmap <Leader>GG             :GitGutterAll<CR>| 					"
nmap <Leader>ggd            :let g:gitgutter_diff_base=''<Left>| 		"gitgutter diff-against. list commits fzf to pick would be good
" nnoremap <Leader>ggm 				:let g:gitgutter_diff_base ='master' \| GitGutter<CR>| 	"diff against master
nnoremap <Leader>ggm 				:call GitGutterDiff('master')<CR>| 			"test
nnoremap <Leader>ggh 				:let g:gitgutter_diff_base ='head' <BAR> GitGutter<CR>| 		"diff against head
nnoremap <Leader>ggi 				:let g:gitgutter_diff_base ='' <BAR> GitGutter<CR>| 				"diff against last commit/default
nnoremap <Leader>ggb 				:let g:gitgutter_diff_base =system("git merge-base master $(git rev-parse head)") <BAR> GitGutter<CR>
" function! GitGutterDiff(...)
" 	let diff = a:0
function! GitGutterDiff(diff)
	" let diff = a:diff
	let g:gitgutter_diff_base_last = g:gitgutter_diff_base 			"stash so can go back quickly...
	let g:gitgutter_diff_base 		 = a:diff
	GitGutter
endfunction
"{{{2          GIT FUGITIVE
nnoremap <Leader>GG           :Git<CR><C-w>H:silent vertical resize 40<CR><C-w>p|    "git state
nnoremap <Leader>GS           :Gstatus<CR>|    "git status
nnoremap <Leader>GC           :Gcommit<CR>|    "git commit
nnoremap <Leader>GL           :Glog<CR>|       "git, all prev revisions of curr buffer in quickfix!
nnoremap <Leader>GB           :Gblame<CR>|     "git blame per-line scroll-locked
"  ^^ also takes range to use git-log L
nnoremap <Leader>GM           :Gmerge<CR>|     "git merge
nnoremap <Leader>GP           :Gpull<CR>|      "git pull
nnoremap <Leader>GF           :Gfetch<CR>|     "git fetch
nnoremap <Leader>GPU          :Gpush<CR>|      "git push
nnoremap <Leader>GR           :Grebase<CR>|    "git rebase
nnoremap <Leader>GMV          :Grename<CR>
"}}}

"{{{2          FZF lists
nnoremap <silent><Leader>gc    :Commits<CR>|    "list git commits
nnoremap <silent><Leader>lgc   :BCommits<CR>|   "for buffer
nnoremap <silent><Leader>ft    :Filetypes<CR>|   "list/set ft
" nnoremap <silent><Leader>b		 :Buffer<CR>|							"FZF rulz
nnoremap <silent><Leader>b		 :Telescope buffers ignore_current_buffer=true sort_mru=true<CR>|							"FZF rulz
nnoremap <silent><Leader>f		 :Telescope current_buffer_fuzzy_find skip_empty_lines=true<CR>|							"FZF rulz
" nnoremap <silent><Leader>b		 :Telescope buffers<CR>|							"FZF rulz
" nnoremap <silent><Leader>B		 :CtrlPBuffer<CR>|							"ctrlp buffer search, way better than buffergator etc...
" nnoremap <silent><Leader>f		 :FZF<CR>|										 "well
" nnoremap <silent><C-p>	    	 :silent! Files<CR>|										 "well
nnoremap <silent><C-p>	    	 :Telescope find_files<CR>|										 "well
" nnoremap <silent><C-p>	    	 :Clap files<CR>|								 "FZF terminal bugging out atm...
nnoremap <silent><Leader>ag		 :Rg<CR>|										 "well
nnoremap <silent><LocalLeader>ag      	 :Ag <C-r><C-w><CR>|                 "search word
nnoremap <Leader><Leader>'     :Rg <C-r><C-w><CR>|"eh how meaningfully differ from c-r.c-w?
nnoremap <Leader>'             :Rg<CR>|"eh how meaningfully differ from c-r.c-w?

" imap     <C-x><C-f>			<Plug>(fzf-complete-file-ag)
nmap     <Leader>ma           <Plug>(fzf-maps-n)
nmap     <Leader>ima          <Plug>(fzf-maps-i)
xmap     <Leader>ma           <Plug>(fzf-maps-x)
omap     <Leader>ma           <Plug>(fzf-maps-o)
imap     <C-x><C-l>           <Plug>(fzf-complete-line)
" Global line completion (not just open buffers. ripgrep required.)
inoremap <expr> <c-x><c-b>    fzf#vim#complete(fzf#wrap({
  \ 'prefix': '^.*$',
  \ 'source': 'rg -n ^ --color always',
  \ 'options': '--ansi --delimiter : --nth 3..',
  \ 'reducer': { lines -> join(split(lines[0], ':\zs')[2:], '') }}))

vnoremap <silent>ag           :call SearchVisualSelectionWithAg()<CR>
function! SearchVisualSelectionWithAg() range
	let old_reg = getreg('"') | let old_regtype = getregtype('"') | let old_clipboard = &clipboard
	set clipboard&
	normal! ""gvy
	let selection = getreg('"')
	call setreg('"', old_reg, old_regtype) | let &clipboard = old_clipboard
	execute 'Ag' selection
endfunction

"}}}
"{{{2    SEXP
" let g:sexp
let g:sexp_insert_after_wrap =1
let g:sexp_mappings = {
    \ 'sexp_move_to_prev_bracket':        '(',   'sexp_move_to_next_bracket':        ')',
    \ 'sexp_move_to_prev_element_head': ',mk',   'sexp_move_to_next_element_head': ',mj',
    \ 'sexp_move_to_prev_element_tail': ',mh',   'sexp_move_to_next_element_tail': ',ml',
    \ 'sexp_move_to_prev_top_element':  ',mp',   'sexp_move_to_next_top_element':  ',mn',
    \ 'sexp_flow_to_prev_open':         ',fd',   'sexp_flow_to_next_open':         ',fs',
    \ 'sexp_flow_to_prev_close':        ',fa',   'sexp_flow_to_next_close':        ',ff',
    \ 'sexp_flow_to_prev_leaf_head':    ',fk',   'sexp_flow_to_next_leaf_head':    ',fj',
    \ 'sexp_flow_to_prev_leaf_tail':    ',fh',   'sexp_flow_to_next_leaf_tail':    ',fl',
    \ 'sexp_select_prev_element':       ',sk',   'sexp_select_next_element':       ',sj',
    \ 'sexp_indent':                     '++',
    \ 'sexp_indent_top':                 '+0',
    \ 'sexp_round_head_wrap_list':       ',8',   'sexp_round_tail_wrap_list':       ',(',
    \ 'sexp_square_head_wrap_list':      ',7',   'sexp_square_tail_wrap_list':      ',/',
    \ 'sexp_curly_head_wrap_list':       ',9',   'sexp_curly_tail_wrap_list':       ',)',
    \ 'sexp_round_head_wrap_element':   ',,8',   'sexp_round_tail_wrap_element':   ',,(',
    \ 'sexp_square_head_wrap_element':  ',,7',   'sexp_square_tail_wrap_element':  ',,/',
    \ 'sexp_curly_head_wrap_element':   ',,9',   'sexp_curly_tail_wrap_element':   ',,)',
    \ 'sexp_insert_at_list_head':        ',i',   'sexp_insert_at_list_tail':        ',a',
    \ 'sexp_splice_list':                ',2',  
    \ 'sexp_convolute':                  ',+',  
    \ 'sexp_raise_list':                 ',o',  
    \ 'sexp_raise_element':              ',O',  
    \ 'sexp_swap_list_backward':         ',k',   'sexp_swap_list_forward':          ',j',
    \ 'sexp_swap_element_backward':      ',h',   'sexp_swap_element_forward':       ',l',
    \ 'sexp_emit_head_element':         ',,j',   'sexp_emit_tail_element':         ',,k',
    \ 'sexp_capture_prev_element':      ',,h',   'sexp_capture_next_element':      ',,l',
    \ }
function! SexpInit() abort
    nmap <buffer> ,o     <Plug>(sexp_raise_list)++
endfunction

augroup sexp_mappings | autocmd!
  autocmd FileType clojure call SexpInit()
augroup END

"}}}
"{{{2           MINIYANK
function! MiniyankAutoCycle() abort
  if get(g:, 'tol_miniyank_recentlyPut', 0)
    <Plug>(miniyank-cycle)
  else
    <Plug>(miniyank-autoput)
    let g:tol_miniyank_recentlyPut = 1
  endif
endfunction
" then make sure turns back to 0 through autocmd of some sort.
" map <expr>p           get(g:, 'tol_miniyank_recentlyPut', 0) ? "\<Plug>(miniyank-cycle)" : "\<Plug>(miniyank-autoput)"<BAR>let g:tol_miniyank_recentlyPut = 1| 		"miniyank replaces normal paste
map p                   <Plug>(miniyank-autoput)
map P                   <Plug>(miniyank-autoPut)| 		"(imap paste rebound in normal section)
map <M-y>               <Plug>(miniyank-cycle)| 			"an extra imap with <c-o> would be good to have, but doesnt seem to cycle so no go
map <M-p> 			        <Plug>(miniyank-cycle)| 			"just a lil extra for p+m-p quick cycle
"}}}

"{{{2          MORE CRAP LEARN TO CHUCK STUFF
nnoremap <Leader>mks          :SSave<CR>y|               "save startify session
noremap <Leader>90						:let @w = float2nr(log10(line("$"))) + 82<BAR>vertical resize <C-r>w<CR>

" nnoremap <Leader>shl 				  :SemanticHighlightToggle<CR>| 			"toggle semantic highlight for vars..
"

" map <silent>-      				    :TComment<CR>| 					"comment/uncomment curr line even more better easier
map <silent>-      				  <Plug>CommentaryLine| 					"comment/uncomment curr line even more better easier
" imap <silent><M--> 	     <C-o>:TComment<CR><C-o>2l| 		"needs to first check whether was commented / how big is a comment, and move apropriately...

vmap 	v 						    <Plug>(expand_region_expand)|	"yeah makes shit ton more sense. Just keep pressing v yo!
vmap 	<Leader>v 		    <Plug>(expand_region_shrink)

nnoremap <silent><M-m> 	 	:MaximizerToggle!<CR>| 	"maximize/restore window

nnoremap <Leader>deo 			:call deoplete#toggle()<CR>
let denite_opts						='-no-empty -auto-resize'
nnoremap <Leader>de 			:Denite -no-empty -auto-resize <Tab>| "-auto-highlight
nnoremap <Leader>dw 			:DeniteCursorWord -no-empty -auto-resize | "-auto-highlight
nnoremap <Leader>deb 			:Denite -auto-resize buffer<CR>| "
if get(g:, 'loaded_denite', 0)
  call denite#custom#map('insert', '<C-j>', '<denite:move_to_next_line>', 'noremap')
  call denite#custom#map('insert', '<C-k>', '<denite:move_to_previous_line>', 'noremap')
endif
"}}}

"{{{2          SNEAK
nmap , <Plug>Sneak_;|     "flipped makes much more sense on a Swedish keyboard - same shift/nonshift direction as n/N
nmap ; <Plug>Sneak_,

nmap f <Plug>Sneak_f|   nmap F <Plug>Sneak_F|  "1-character enhanced 'f'
xmap f <Plug>Sneak_f|   xmap F <Plug>Sneak_F|  "visual-mode
omap f <Plug>Sneak_f|   omap F <Plug>Sneak_F|  "operator-pending-mode

nmap t <Plug>Sneak_t|   nmap T <Plug>Sneak_T|  "1-character enhanced 't'
xmap t <Plug>Sneak_t|   xmap T <Plug>Sneak_T|  "visual-mode
omap t <Plug>Sneak_t|   omap T <Plug>Sneak_T|  "operator-pending-mode

omap s	<Plug>Sneak_s|		"not sure why z not mapped by default like it says in readme... weird. Something is breaky with mappign z, weird.
omap S	<Plug>Sneak_S|		"brty hack test, fix so horiz view doesnt stay all shitty after windows are resized. need silent! since craps out when returning from FZF terminal window, somehow gets executed before actually leaving terminal?ut sticking to s/S makes more sense anyways surely? cause they're free ffs
omap z	<Plug>Sneak_s|		"somehow they don't work even when mapped tho so here's z again... argh.
omap Z	<Plug>Sneak_S|		"
"{{{2         META
noremap <silent># 								:Meta<CR>
" noremap <silent><Leader>3 			  :Meta<CR>
" noremap ## 							  :MetaResume<CR>|    "gone so single # slightly faster...
noremap <silent><Leader>3         :Meta! #file<CR>
noremap <silent><Leader>#         :Meta!<CR>
noremap <silent><Leader>*				  :MetaCursorWord<CR>
" noremap <silent><Leader>* :MetaResumeCursorWord<CR>
noremap <Leader><Leader><Leader>* 			  :sp<CR>:MetaResumeCursorWord<CR>
nnoremap <silent> <LocalLeader>me :MetaReload<CR>

" vnoremap <silent><Leader>3 				"vy:Meta <C-R>v <CR>|		"visual from selection, all good. But make a "ListaWithSelection" or ListaVisual <Plug>
"{{{2 				MULTIPAGE
function! MultiPage() "TODO: set some register to current line pos
	split | clearjumps | wincmd T "create split, move window to new tab
	MPageToggle
	windo set wrap! | call DisableRelativeNumbers()
	10wincmd l 		"move to rightmost window bc scrolling only works from that end for some reason
endfun
nnoremap <Leader>mp 			:call MultiPage()<CR>| 	"}}}

"{{{2         SYNTAX HIGHLIGHT HELPERS
function! HighlightGroupAutoEcho() "continiously echo hi group under cursor, using zS from whatever tpope plug....
  if !get(g:, 'highlightGroupBeingEchoed', 0)
    let g:highlightGroupBeingEchoed = 1
    let g:oldcmdheight = &cmdheight

    function! GetIt() abort
      let l:wrd = expand('<cword>')
      if get(b:, 'last_wrd', '') == l:wrd
        return
      endif
      let b:last_wrd = l:wrd

      redir => l:syn_cursor
      " redir @h
      normal zS
      " call scriptease#synnames_map(1)
      redir END
      " some funky shit happens when runs redir, writes and echoes and yeah it aint fucking clean redirecton lol

      let l:syns = uniq(split(l:syn_cursor))
      " let l:syns = uniq(split(@h))
      call filter(l:syns, 'v:val !~ "rainbowParens.*"')

      "no go since stupid redir above nukes old and if redir below lose color
      " if get(b:, 'last_syns', []) == l:syns
      "   return
      " endif
      " let b:last_syns = copy(l:syns)

      let l:eh = winsaveview()
      let &cmdheight = len(l:syns) + 1

      " redir => l:out
      for hl in l:syns[0:3] "prob limit tho
        if !empty(hl)
         exec "hi ".hl
       endif
      endfor " but then further call on group it links to so get all the way.
      " redir END
      " echo l:out  |"color gone...
      call winrestview(l:eh)
    endfunction
    
    augroup HighlightEcho
      " autocmd CursorMoved *   normal zS
      autocmd CursorMoved *  call GetIt()
    augroup END
    " aka <Plug>ScripteaseSynnames aka
    " :<C-U>exe scriptease#synnames_map(v:count)<CR>
  else
    unlet g:highlightGroupBeingEchoed
    autocmd! HighlightEcho CursorMoved *
    let &cmdheight = g:oldcmdheight
  endif
endfunction
nnoremap <silent><Leader>zS   :call HighlightGroupAutoEcho()<CR>

" Show syntax highlighting groups for word under cursor with <leader>s
" From Vimcasts #25: http://vimcasts.org/episodes/creating-colorschemes-for-vim/
" nnoremap <leader>h :call <SID>SynStack()<CR>
function! <SID>SynStack()
	if !exists("*synstack")
		return
	endif
	echo map(synstack(line('.'), col('.')), 'synIDattr(v:val, "name")')
endfunc
"}}}

"}}}

let g:indent_blankline_char = '┊'
let g:indent_blankline_context_char = '┊'
" let g:indent_blankline_char = ''
" let g:indent_blankline_context_char = ''
" let g:indent_blankline_context_char = '⌇'
" let g:indent_blankline_char_list = ['|', '¦', '┆', '┊']
" let g:indent_blankline_context_char_list = ['|', '¦', '┆', '┊']
let g:indent_blankline_char_list = []
let g:indent_blankline_context_char_list = []
let g:indent_blankline_use_treesitter = v:true
let g:indent_blankline_show_first_indent_level = v:false
" let g:indent_blankline_context_pattern_highlight = {'function': 'Function'}
" let g:indent_blankline_context_pattern_highlight = {'function': 'Function', 'class': 'Class'}
" let g:indent_blankline_context_pattern_highlight = {}
" hi link IndentBlanklineContextStart  Special
" hi link IndentBlanklineContextChar   Warning
hi IndentBlanklineContextStart  gui=undercurl,italic
let g:indent_blankline_filetype_exclude = ['lspinfo', 'checkhealth', 'help', 'clojure']

nnoremap <silent> <M-BS> <cmd>lua vim.lsp.buf.code_action()<CR>



" "{{{2 			RELOAD VIMRC
augroup reload_vimrc | autocmd!
  " autocmd BufWritePost .vimrc,vimrc		silent	try|call ReloadVimRc()|catch /^Vim\%((\a\+)\)\=\(:E127\|:E122\)/|endtry
  autocmd BufWritePost .vimrc,vimrc,inig.vim		silent	let g:saved_cursor_pos = getpos('.')|source $MYVIMRC|call RefreshUI()|call setpos('.', g:saved_cursor_pos)
augroup END

function! ReloadVimRc()						" must call silent! and not abort, or else
  " breakadd here
  try
    source ~/.config/nvim/init.vim
  finally
    call RefreshUI()
  endtry
endfunction

function! RefreshUI()
	if exists(':AirlineRefresh')  		| AirlineRefresh
	else															| redraw!					| endif
	if exists('g:loaded_webdevicons') | call webdevicons#softRefresh()  | endif "helps fix NERDTree window when it shows line numbers and shit post-reload
	" call cursorword#highlight()
	" syntax sync fromstart "right this sorts some minor stuff but absolutely ruins large files
endfunction " was airline wrecking reload. had to refresh it+reload syntax stuf. now works without? cant remember why

"}}}


"{{{2 			LUA
lua << EOF

-- Load lua config and Lazy plugins
-- vim.lsp.set_log_level('debug')
require("config")

local animate = require('mini.animate')
animate.setup({
    cursor = {
      enable = true, -- Whether to enable this animation
      timing = animate.gen_timing.linear({ duration = 100, unit = 'total' }),
      path = animate.gen_path.line({
        predicate = function() return true end,
      }),
    },
    scroll = {
      enable = true, -- Whether to enable this animation
      timing = animate.gen_timing.linear({ duration = 150, unit = 'total' }),
    },
    resize = {
      enable = true, -- Whether to enable this animation
      timing = animate.gen_timing.linear({ duration = 170, unit = 'total' }),
    },
    open = {
      enable = true, -- Whether to enable this animation
      timing = animate.gen_timing.linear({ duration = 170, unit = 'total' }),
    },
    close = {
      enable = true, -- Whether to enable this animation
      timing = animate.gen_timing.linear({ duration = 170, unit = 'total' }),
    },
})

  -- Set up nvim-cmp.
local cmp = require'cmp'
local lspkind = require'lspkind'

cmp.setup({
    snippet = {
      -- REQUIRED - you must specify a snippet engine
      expand = function(args)
        vim.snippet.expand(args.body) -- For native neovim snippets (Neovim v0.10+)
      end,
    },
    window = {
      completion = cmp.config.window.bordered(),
      documentation = cmp.config.window.bordered(),
    },
    
   formatting = {
     format = function(entry, vim_item)
       -- Optionally mark duplicates
       if vim_item then
         vim_item.dup = 0 -- 0 = never duplicate, 1 = allow
       end
       return lspkind.cmp_format({
         mode = 'symbol_text', -- show only symbol annotations
         maxwidth = 80, -- prevent the popup from showing more than provided characters (e.g 50 will not show more than 50 characters)
                         -- can also be a function to dynamically calculate max width such as 
                         -- maxwidth = function() return math.floor(0.45 * vim.o.columns) end,
         ellipsis_char = '...', -- when popup menu exceed maxwidth, the truncated part would show ellipsis_char instead (must define maxwidth first)
         show_labelDetails = true, -- show labelDetails in menu. Disabled by default

         -- The function below will be called before any actual modifications from lspkind
         -- so that you can provide more controls on popup customization. (See [#30](https://github.com/onsails/lspkind-nvim/pull/30))
         before = function (inner_entry, inner_vim_item)
             return inner_vim_item
         end
       })(entry, vim_item)
     end,
   },
 
  sorting = {
    comparators = {
      cmp.config.compare.priority,
      cmp.config.compare.offset,
      cmp.config.compare.exact,
      cmp.config.compare.score,
      function(entry1, entry2)
        -- Custom de-duplication by label
        if entry1.completion_item.label == entry2.completion_item.label then
          return false
        end
      end,
      cmp.config.compare.kind,
      cmp.config.compare.sort_text,
      cmp.config.compare.length,
      cmp.config.compare.order,
    },
  },


    mapping = cmp.mapping.preset.insert({
      ['<C-b>'] = cmp.mapping.scroll_docs(-4),
      ['<C-f>'] = cmp.mapping.scroll_docs(4),
      ['<C-Space>'] = cmp.mapping.complete(),
      ['<C-e>'] = cmp.mapping.abort(),
      -- ['<Esc>'] = cmp.mapping.abort(),
      ['<Esc>'] = function(fallback)
         if cmp.visible() then
           cmp.mapping.abort()
           require("copilot.suggestion").dismiss()
           fallback()
         else
           require("copilot.suggestion").dismiss()
           fallback()
         end
       end,
      -- ['<CR>'] = cmp.mapping.confirm({ behavior = cmp.ConfirmBehavior.Replace, select = true }), -- Accept currently selected item. Set `select` to `false` to only confirm explicitly selected items.
      ['<CR>'] = cmp.mapping(function(fallback)
        if cmp.visible() and cmp.get_active_entry() then
            -- cmp.confirm({ behavior = cmp.ConfirmBehavior.Replace, select = true })
            cmp.confirm({ behavior = cmp.ConfirmBehavior.Replace })
        else
            fallback()
        end
    end, { 'i', 's' }),
    ['<C-l>'] = cmp.mapping(function(fallback)
        if cmp.visible() then
          return cmp.complete_common_string()
        end
        fallback()
      end, { 'i', 'c' }),
      ['<Tab>'] = function(fallback)
        if cmp.visible() then
          cmp.select_next_item({ behavior = cmp.SelectBehavior.Select })
        --elseif vim.snippet.expandable_or_jumpable() then
        --  vim.snippet.expand(args.body)
        else
          fallback()
        end
      end,
      ['<S-Tab>'] = function(fallback)
        if cmp.visible() then
          cmp.select_prev_item({ behavior = cmp.SelectBehavior.Select })
        elseif vim.snippet.jumpable(-1) then
          vim.snippet.jump(-1)
        else
          fallback()
        end
      end,
     }),
    sources = cmp.config.sources({
        { name = "copilot" },
        { name = 'lazydev'},
        { name = 'nvim_lsp' },
        { name = 'conjure' },
        { name = 'path' },
    },
        --{ name = 'tmux',
        --   option = {
        --     -- Source from all panes in session instead of adjacent panes
        --     all_panes = true,

        --     -- Completion popup label
        --     label = '[tmux]',

        --     -- Trigger character
        --     trigger_characters = { '.' },

        --     -- Specify trigger characters for filetype(s)
        --     -- { filetype = { '.' } }
        --     trigger_characters_ft = {},

        --     -- Keyword patch mattern
        --     keyword_pattern = [[\w\+]],

        --     -- Capture full pane history
        --     -- `false`: show completion suggestion from text in the visible pane (default)
        --     -- `true`: show completion suggestion from text starting from the beginning of the pane history.
        --     --         This works by passing `-S -` flag to `tmux capture-pane` command. See `man tmux` for details.
        --     capture_history = true,
        --   }
        --},
     {
        { name = 'buffer' },
      })
  })
-- If you want insert `(` after select function or method item
local cmp_autopairs = require('nvim-autopairs.completion.cmp')
cmp.event:on(
    'confirm_done',
    cmp_autopairs.on_confirm_done()
)

--cmp.event:on("menu_opened", function()
--    vim.b.copilot_suggestion_hidden = true
--end)
--
--cmp.event:on("menu_closed", function()
--    vim.b.copilot_suggestion_hidden = false
--end)

   -- Use buffer source for `/` and `?` (if you enabled `native_menu`, this won't work anymore).
  cmp.setup.cmdline({ '/', '?' }, { mapping = cmp.mapping.preset.cmdline(), sources = { { name = 'buffer' }
    }
  })

  -- Use cmdline & path source for ':' (if you enabled `native_menu`, this won't work anymore).
  cmp.setup.cmdline(':', {
    mapping = cmp.mapping.preset.cmdline(),
    sources = cmp.config.sources({
      { name = 'path' }
    }, {
      { name = 'cmdline' }
    }),
    matching = { disallow_symbol_nonprefix_matching = false }
  })

  -- Set up lspconfig.
  --local capabilities = require('cmp_nvim_lsp').default_capabilities()
  local capabilities = vim.lsp.protocol.make_client_capabilities()
  capabilities = require('cmp_nvim_lsp').default_capabilities(capabilities)

  -- 2. Restrict to only UTF-16 so every server picks the same encoding
  capabilities.general = capabilities.general or {}
  capabilities.general.positionEncodings = { "utf-16" }     -- only UTF-16

  capabilities.textDocument.completion.completionItem.snippetSupport = true
  capabilities.textDocument.completion.completionItem.resolveSupport = {
      properties = { "documentation", "detail", "additionalTextEdits" },
    }

    -- a function that finds your true project root
    local function get_python_root(fname)
        -- look for these files/dirs in parent chain
        if type(fname) ~= "string" then
            fname = vim.api.nvim_buf_get_name(0)
        end
        local patterns = {
            'pyproject.toml',
            "pyrightconfig.json",
            'setup.py',
            'setup.cfg',
            'requirements.txt',
            '.git',
        }
        --return function(fname)
            return vim.fs.find(patterns, { upwards = true, path = fname })
            -- fallback to the file’s directory if nothing else matches
            or vim.fs.dirname(fname)
        --end
    end


  -- Replace <YOUR_LSP_SERVER> with each lsp server you've enabled.
  -- vim.lsp.config['jedi_language_server'].setup {
  --   capabilities = capabilities
  -- }

  -- local on_attach = function(client, bufnr)
  --   if client.name == 'ruff_lsp' then
  --    -- Disable hover in favor of Pyright
  --    client.server_capabilities.hoverProvider = false
  --   end
  -- end

  vim.lsp.config('ruff', {
      -- on_attach = on_attach,
      capabilities = capabilities,
      cmd = { 'ruff'},
      --root_markers = { 'pyproject.toml' },
      root_dir = get_python_root,
      --init_options = {
      --  --configuration = "~/CODE/engrate/pyproject.toml",
      filetypes = {'python'},
      --  -- configurationPreference = "editorFirst"
      --}
  })
  vim.lsp.enable('ruff')
  vim.lsp.config('pyright', {
    -- on_attach = on_attach,
    capabilities = capabilities,
    cmd = { 'pyright'},
    -- root_dir = function()
    --   return vim.fn.getcwd()
    -- end,
    --root_markers = { 'pyproject.toml' },
    root_dir = get_python_root,
    filetypes = {'python'},
    settings = {
      pyright = {
        -- Using Ruff's import organizer
        disableOrganizeImports = true,
      },
      python = {
        pythonPath = vim.fn.getcwd() .. "/.venv/bin/python",
        venvPath   = vim.fn.getcwd(),
        venv       = ".venv",
        analysis = {
          -- Ignore all files for analysis to exclusively use Ruff for linting
          -- ignore = { '*' },
          diagnosticMode = "workspace",
        },
      },
   },
 })
  vim.lsp.enable('pyright')
  --require("dap-python").setup("uv")
  -- vim.lsp.config.pylsp.setup({
  --   -- on_attach = on_attach,
  --   settings = {},
  --   capabilities = capabilities,
  -- })
  vim.lsp.config('clojure_lsp', {
    capabilities = capabilities,
    cmd = { vim.fn.exepath('clojure-lsp') },
    filetypes = { 'clojure' },
    root_dir = vim.fs.root(0, { 'deps.edn', 'project.clj', 'shadow-cljs.edn', '.git' }),
  })
  vim.lsp.enable('clojure_lsp')

  
vim.lsp.config('luals', {
    -- Command and arguments to start the server.
    cmd = { 'lua-language-server' },

    -- Filetypes to automatically attach to.
    filetypes = { 'lua' },

    -- Sets the "root directory" to the parent directory of the file in the
    -- current buffer that contains either a ".luarc.json" or a
    -- ".luarc.jsonc" file. Files that share a root directory will reuse
    -- the connection to the same LSP server.
    -- Nested lists indicate equal priority, see |vim.lsp.Config|.
    root_markers = { { '.luarc.json', '.luarc.jsonc' }, '.git', "lua/" },

    -- Specific settings to send to the server. The schema for this is
    -- defined by the server. For example the schema for lua-language-server
    -- can be found here https://raw.githubusercontent.com/LuaLS/vscode-lua/master/setting/schema.json
    settings = {
        Lua = {
            diagnostics = { globals = { 'vim', 'hs' } },
            runtime = {
                version = 'LuaJIT',
            },
            workspace = {
                library = {"/Users/tol/.hammerspoon/Spoons/EmmyLua.spoon/annotations",
                          vim.api.nvim_get_runtime_file("", true)},
                checkThirdParty = false,
            }
        }
    }
})
vim.lsp.enable('luals')
-- vim.lsp.enable('fennel_ls')
-- 
local fennel_ls = (
    vim.fn.exepath("fennel-ls") ~= ""
    and vim.fn.exepath("fennel-ls"))
    or ((vim.fn.system("brew --prefix fennel-ls"):gsub("%s+$", "")) .. "/bin/fennel-ls")

vim.lsp.config("fennel_ls", {
  cmd = { fennel_ls },
  capabilities = capabilities,
  filetypes = { "fennel" },
  root_markers = { "flsproject.fnl", ".git" },
})
vim.lsp.enable("fennel_ls")

 -- Bash Language Server
 vim.lsp.config('bashls', {
   capabilities = capabilities,
   cmd = { 'bash-language-server', 'start' },
   filetypes = { 'sh', 'bash' },
   root_markers = { '.git' },
 })
 vim.lsp.enable('bashls')
 
 -- Clangd (C/C++)
 vim.lsp.config('clangd', {
   capabilities = capabilities,
   cmd = { 'clangd', '--background-index' },
   filetypes = { 'c', 'cpp', 'objc', 'objcpp', 'cuda', 'proto' },
   root_markers = { 'compile_commands.json', 'compile_flags.txt', '.git' },
 })
 vim.lsp.enable('clangd')
 -- Rust-analyzer (Rust)
 vim.lsp.config('rust-analyzer', {
   capabilities = capabilities,
   cmd = { 'rust-analyzer' },
   filetypes = { 'rust' },
   root_markers = { 'Cargo.toml', '.git' },
 })
 vim.lsp.enable('rust-analyzer')
-- 
-- -- CSS Language Server
-- vim.lsp.config('cssls', {
--   capabilities = capabilities,
--   cmd = { 'vscode-css-language-server', '--stdio' },
--   filetypes = { 'css', 'scss', 'less' },
--   root_markers = { 'package.json', '.git' },
-- })
-- vim.lsp.enable('cssls')
-- 
-- -- CSS Variables Language Server
-- vim.lsp.config('css_variables', {
--   capabilities = capabilities,
--   cmd = { 'css-variables-language-server', '--stdio' },
--   filetypes = { 'css', 'scss', 'less' },
--   root_markers = { 'package.json', '.git' },
-- })
-- vim.lsp.enable('css_variables')
-- 
-- -- Docker Compose Language Service
-- vim.lsp.config('docker_compose_language_service', {
--   capabilities = capabilities,
--   cmd = { 'docker-compose-langserver', '--stdio' },
--   filetypes = { 'yaml.docker-compose', 'yaml' },
--   root_markers = { 'docker-compose.yaml', 'docker-compose.yml', 'compose.yaml', 'compose.yml', '.git' },
-- })
-- vim.lsp.enable('docker_compose_language_service')
-- 
-- -- Docker Language Server
-- vim.lsp.config('dockerls', {
--   capabilities = capabilities,
--   cmd = { 'docker-langserver', '--stdio' },
--   filetypes = { 'dockerfile' },
--   root_markers = { '.git' },
-- })
-- vim.lsp.enable('dockerls')
-- 
-- -- Dockerfile Language Server
-- vim.lsp.config('docker_language_server', {
--   capabilities = capabilities,
--   cmd = { 'docker-language-server-nodejs', '--stdio' },
--   filetypes = { 'dockerfile' },
--   root_markers = { '.git' },
-- })
-- vim.lsp.enable('docker_language_server')
-- 
-- -- Fish Language Server
-- vim.lsp.config('fish_lsp', {
--   capabilities = capabilities,
--   cmd = { 'fish-lsp', 'start' },
--   filetypes = { 'fish' },
--   root_markers = { '.git' },
-- })
-- vim.lsp.enable('fish_lsp')
-- 
-- -- GLSL Analyzer
-- vim.lsp.config('glsl_analyzer', {
--   capabilities = capabilities,
--   cmd = { 'glsl_analyzer' },
--   filetypes = { 'glsl', 'vert', 'frag', 'geom', 'tesc', 'tese', 'comp' },
--   root_markers = { '.git' },
-- })
-- vim.lsp.enable('glsl_analyzer')
-- 
-- -- HTML Language Server
-- vim.lsp.config('html', {
--   capabilities = capabilities,
--   cmd = { 'vscode-html-language-server', '--stdio' },
--   filetypes = { 'html', 'htmldjango' },
--   root_markers = { 'package.json', '.git' },
-- })
-- vim.lsp.enable('html')
-- 
-- -- PostgreSQL Language Server
-- vim.lsp.config('postgres_lsp', {
--   capabilities = capabilities,
--   cmd = { 'postgres-lsp' },
--   filetypes = { 'sql', 'pgsql' },
--   root_markers = { '.git' },
-- })
-- vim.lsp.enable('postgres_lsp')
-- 
-- -- Python LSP Server (alternative to Pyright, keeping commented as you have pyright enabled)
-- -- vim.lsp.config('pylsp', {
-- --   capabilities = capabilities,
-- --   cmd = { 'pylsp' },
-- --   filetypes = { 'python' },
-- --   root_dir = get_python_root,
-- --   settings = {
-- --     pylsp = {
-- --       plugins = {
-- --         pycodestyle = { enabled = false },
-- --         mccabe = { enabled = false },
-- --         pyflakes = { enabled = false },
-- --       }
-- --     }
-- --   }
-- -- })
-- -- vim.lsp.enable('pylsp')
-- 
-- -- Terraform Language Server
-- vim.lsp.config('terraformls', {
--   capabilities = capabilities,
--   cmd = { 'terraform-ls', 'serve' },
--   filetypes = { 'terraform', 'tf', 'terraform-vars' },
--   root_markers = { '.terraform', '.git' },
-- })
-- vim.lsp.enable('terraformls')
-- 
-- -- TypeScript Language Server
-- vim.lsp.config('ts_ls', {
--   capabilities = capabilities,
--   cmd = { 'typescript-language-server', '--stdio' },
--   filetypes = { 'javascript', 'javascriptreact', 'javascript.jsx', 'typescript', 'typescriptreact', 'typescript.tsx' },
--   root_markers = { 'package.json', 'tsconfig.json', 'jsconfig.json', '.git' },
-- })
-- vim.lsp.enable('ts_ls')
-- 
-- cmp.setup.filetype('gitcommit', {
--     sources = cmp.config.sources({
--       { name = 'git' },
--     }, {
--       { name = 'buffer' },
--     })
--  })

vim.api.nvim_set_hl(0, "CmpItemKindCopilot", {fg ="#8CB684"})



-- local bufnr = vim.api.nvim_get_current_buf()
-- local params = { textDocument = vim.lsp.util.make_text_document_params(bufnr) }
-- 
-- vim.lsp.buf_request(0, "textDocument/semanticTokens/full", params,
--   function(err, result, ctx, config)
--     if err then
--         print("Error fetching semantic tokens: " .. vim.inspect(err))
--         return
--     end
--     if not result or not result.data then
--         print("No semantic tokens returned")
--         return
--     end
--     -- Print the raw data for semantic tokens
--     print(vim.inspect(result.data))
--   end
-- )
 





--  local lsp = require 'lspconfig'
--  require'lspconfig'.clangd.setup {
--          cmd = { "clangd", "--background-index", "--query-driver=/Users/tol/.espressif/tools/xtensa-esp32-elf/esp-2020r3-8.4.0/**/bin/xtensa-esp32-elf-*" },
--          root_dir = lsp.util.root_pattern('build/compile_commands.json', '.git'),
--          }
--
-- local use = require('packer').use
-- require('packer').startup(function()
--   use 'neovim/nvim-lspconfig' -- Collection of configurations for built-in LSP client
--   use 'hrsh7th/nvim-cmp' -- Autocompletion plugin
--   use 'hrsh7th/cmp-nvim-lsp' -- LSP source for nvim-cmp
--   use 'saadparwaiz1/cmp_luasnip' -- Snippets source for nvim-cmp
--   use 'L3MON4D3/LuaSnip' -- Snippets plugin
-- end)
--
-- -- Add additional capabilities supported by nvim-cmp
-- local capabilities = vim.lsp.protocol.make_client_capabilities()
-- capabilities = require('cmp_nvim_lsp').update_capabilities(capabilities)
--
--
-- local lspconfig = require('lspconfig')
--
-- -- Enable some language servers with the additional completion capabilities offered by nvim-cmp
-- local servers = { 'clangd' }
-- for _, lsp in ipairs(servers) do
--   lspconfig[lsp].setup {
--     -- on_attach = my_custom_on_attach,
--     capabilities = capabilities,
--   }
-- end
--
-- -- Set completeopt to have a better completion experience
-- vim.o.completeopt = 'menuone,noselect'
--
-- -- luasnip setup
-- local luasnip = require 'luasnip'
--
-- -- nvim-cmp setup
-- local cmp = require 'cmp'
-- cmp.setup {
--   snippet = {
--     expand = function(args)
--       require('luasnip').lsp_expand(args.body)
--     end,
--   },
--   mapping = {
--     ['<C-p>'] = cmp.mapping.select_prev_item(),
--     ['<C-n>'] = cmp.mapping.select_next_item(),
--     ['<C-d>'] = cmp.mapping.scroll_docs(-4),
--     ['<C-f>'] = cmp.mapping.scroll_docs(4),
--     ['<C-Space>'] = cmp.mapping.complete(),
--     ['<C-e>'] = cmp.mapping.close(),
--     ['<CR>'] = cmp.mapping.confirm {
--       behavior = cmp.ConfirmBehavior.Replace,
--       select = true,
--     },
--     ['<Tab>'] = function(fallback)
--       if cmp.visible() then
--         cmp.select_next_item()
--       elseif luasnip.expand_or_jumpable() then
--         luasnip.expand_or_jump()
--       else
--         fallback()
--       end
--     end,
--     ['<S-Tab>'] = function(fallback)
--       if cmp.visible() then
--         cmp.select_prev_item()
--       elseif luasnip.jumpable(-1) then
--         luasnip.jump(-1)
--       else
--         fallback()
--       end
--     end,
--   },
--   sources = {
--     { name = 'nvim_lsp' },
--     { name = 'luasnip' },
--   },
-- }



-- LSP / CLOJURE ETC


vim.api.nvim_create_autocmd({ 'VimEnter', 'VimResized' }, {
  desc = 'Setup LSP hover window',
  callback = function()
    vim.g.hover_window_width = math.floor(vim.o.columns * 0.9)
    vim.g.hover_window_height = math.floor(vim.o.lines * 0.4)

    --vim.lsp.handlers['hover'] = vim.lsp.with(vim.lsp.handlers.hover, {
    --  border = 'rounded',
    --  max_width = width,
    --  max_height = height,
    --})
  end,
})

vim.api.nvim_create_autocmd('LspAttach', {
  callback = function(args)
    local client = vim.lsp.get_client_by_id(args.data.client_id)
    if client:supports_method('textDocument/completion') then
          -- Optional: trigger autocompletion on EVERY keypress. May be slow!
          -- local chars = {}; for i = 32, 126 do table.insert(chars, string.char(i)) end
          -- client.server_capabilities.completionProvider.triggerCharacters = chars

          vim.lsp.completion.enable(true, client.id, args.buf, {autotrigger = true})
    end
    if client.supports_method('textDocument/rename') then
        vim.keymap.set('n', 'gR', function()
            vim.lsp.buf.rename()
        end)
      -- Create a keymap for vim.lsp.buf.rename()
    end
    if client.supports_method('textDocument/implementation') then
      -- Create a keymap for vim.lsp.buf.implementation
        vim.keymap.set('n', 'gi', function()
            vim.lsp.buf.implementation()
        end)
    end
    vim.keymap.set('n', 'gd', function()
        vim.lsp.buf.definition()
    end)
    -- vim.keymap.set('n', 'gd', function()
    --     local params = vim.lsp.util.make_position_params()
    --     local res = vim.lsp.buf_request_sync(0, 'textDocument/definition', params, 500)
    --     if not res or vim.tbl_isempty(res) then
    --         vim.cmd('normal! gd')
    --     else
    --         -- jump to first location
    --         local def = res[1][1]
    --         vim.lsp.util.jump_to_location(def, 'utf-8')
    --     end
    -- end, { noremap = true, silent = true })
    vim.keymap.set('n', 'gh', function()
        vim.lsp.buf.hover({
            border = 'rounded',
            max_width = vim.g.hover_window_width,
            max_height = vim.g.hover_window_height,
        })
    end)
    vim.keymap.set('n', 'gr', function()
        vim.lsp.buf.references()
    end)
    vim.keymap.set('n', 'gu', function()
        vim.lsp.buf.incoming_calls()
    end)
    vim.keymap.set('n', 'gq', function()
        vim.lsp.buf.format()
    end)
    vim.keymap.set('v', 'gq', function()
        vim.lsp.buf.format()
    end)
    vim.keymap.set('n', '<M-CR>', vim.lsp.buf.code_action)
  end,
})


EOF




" if !get(g:, 'vimrc_resourced', 0) != 1
"     " source ~/.config/nvim/init.vim
"     call ReloadVimRc()
"     let g:vimrc_resourced = 1
" endif
" 
" }}}
