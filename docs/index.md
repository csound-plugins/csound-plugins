# Csound Plugins

Welcome to the csound-plugins documentation 

This is a collection of plugins for [csound](https://csound.com/)

# Installation

See [Installation](Installation.md)

----


## pathtools

Cross-platform path handling and string opcodes

* [findFileInPath](opcodes/findFileInPath.md): Find a file inside the search paths of the csound environment 
* [getEnvVar](opcodes/getEnvVar.md): Get the value of an environment variable 
* [pathAbsolute](opcodes/pathAbsolute.md): Returns the absolute path of a file 
* [pathIsAbsolute](opcodes/pathIsAbsolute.md): Returns 1 if the path of a file is absolute 
* [pathJoin](opcodes/pathJoin.md): Join two parts of a path according to the current platform 
* [pathRelative](opcodes/pathRelative.md): Returns a path relative to another path 
* [pathRelativek](opcodes/pathRelativek.md): Returns a path relative to another path at performance time 
* [pathNative](opcodes/pathNative.md): Convert a path to its native version 
* [pathSplit](opcodes/pathSplit.md): Split a path into directory and basename 
* [pathSplitk](opcodes/pathSplitk.md): Split a path into directory and basename at perf-time 
* [pathSplitExt](opcodes/pathSplitExt.md): Split a path into prefix and extension 
* [pathSplitExtk](opcodes/pathSplitExtk.md): Split a path into prefix and extension at performance time 
* [scriptDir](opcodes/scriptDir.md): Get the directory of the loaded orc/csd file 
* [sysPlatform](opcodes/sysPlatform.md): Get a string description of the current system platform 
* [strsplit](opcodes/strsplit.md): Split a string at a given separator 
* [strjoin](opcodes/strjoin.md): Concatenate any number of strings 


## klib

A hashtable for csound

* [dict_new](opcodes/dict_new.md): Create a hashtable 
* [dict_dump](opcodes/dict_dump.md): Dumps the contents of this dict as a string 
* [dict_free](opcodes/dict_free.md): Free a hashtable 
* [dict_get](opcodes/dict_get.md): Get a value from a hashtable 
* [dict_geti](opcodes/dict_geti.md): Get a string value from a hashtable at init time 
* [dict_loadstr](opcodes/dict_loadstr.md): Creates and fills a new dict from a string definition 
* [dict_update](opcodes/dict_update.md): Update a dict with another dict 
* [dict_set](opcodes/dict_set.md): Set a value from a hashtable 
* [dict_size](opcodes/dict_size.md): Returns the number of key:value pairs in a dict 
* [dict_query](opcodes/dict_query.md): Query different properties of a dict 
* [dict_exists](opcodes/dict_exists.md): Returns 1 if the dict exists, 0 otherwise 
* [dict_print](opcodes/dict_print.md): Prints the contents of a dict 
* [dict_iter](opcodes/dict_iter.md): Iterate over the key-value pairs of a dict 
* [dict_del](opcodes/dict_del.md): Remove a key:value pair from a hashtable 
* [dict_delk](opcodes/dict_delk.md): Remove a key:value pair from a hashtable at perf time 
* [sref](opcodes/sref.md): Insert a string into a global registry and return a reference to it 
* [sderef](opcodes/sderef.md): Retrieves a read-only string from the cache 
* [pool_new](opcodes/pool_new.md): Create an empty  pool 
* [pool_gen](opcodes/pool_gen.md): Create a pool and fill it with values 
* [pool_pop](opcodes/pool_pop.md): Pop (get) an item from a pool 
* [pool_push](opcodes/pool_push.md): Push an item into a pool 
* [pool_size](opcodes/pool_size.md): Returns the size of a pool 
* [pool_capacity](opcodes/pool_capacity.md): Returns the capacity of a pool 
* [pool_at](opcodes/pool_at.md): Returns the item of a pool at a given index 
* [pool_isfull](opcodes/pool_isfull.md): Returns 1 if the pool is full 
* [pool_free](opcodes/pool_free.md): Deletes a pool, frees its memory 


## poodle

Faust plugins ported to csound

* [zitarev](opcodes/zitarev.md): Faust port of zita rev 
* [fofcyclevoc](opcodes/fofcyclevoc.md): Port of faust's "Sf Formant FOF Cycle" vocal model 


## sndmeta

opcodes using libsndfile

* [filereadmeta](opcodes/filereadmeta.md): Read metadata from a soundfile 


## risset

Opcodes to access risset package metadata

* [risset](opcodes/risset.md): Get information from risset's package manager 


## else

Miscellaneous plugins

* [accum](opcodes/accum.md): Simple accumulator of scalar values 
* [atstop](opcodes/atstop.md): Schedule an instrument at the end of the current instrument 
* [bisect](opcodes/bisect.md): Returns the fractional index of a value within a sorted array / tab 
* [crackle](opcodes/crackle.md): generates noise based on a chaotic equation 
* [cuetrig](opcodes/cuetrig.md): Generate a trigger at given time values 
* [deref](opcodes/deref.md): Dereference a previously created reference to a variable 
* [detectsilence](opcodes/detectsilence.md): Detect when input falls below an amplitude threshold 
* [diode_ringmod](opcodes/diode_ringmod.md): A ring modulator with optional non-linearities 
* [extendarray](opcodes/extendarray.md): Extend one array with the contents of a second array, in place 
* [fileexists](opcodes/fileexists.md): Returns 1 if a file exists and can be read 
* [findarray](opcodes/findarray.md): Find an element in an array 
* [frac2int](opcodes/frac2int.md): Convert the fractional part of a number into an integer 
* [ftfill](opcodes/ftfill.md): create a table and fill it with values (like fillarray but for f-tables) 
* [ftfind](opcodes/ftfind.md): Find an element in a table 
* [ftnew](opcodes/ftnew.md): creates a new table of a given size 
* [ftsetparams](opcodes/ftsetparams.md): Set metadata parameters of a table, as if it was loaded via GEN1 
* [gaintovel](opcodes/gaintovel.md): Map amplitude 0-1 to velocity (0-127) 
* [initerror](opcodes/initerror.md): Throws an error message at init 
* [interp1d](opcodes/interp1d.md): Interpolate between elements of an array/table 
* [lfnoise](opcodes/lfnoise.md): low frequency, band-limited noise 
* [linenv](opcodes/linenv.md): A triggerable linear envelope with sustain segment 
* [linexp](opcodes/linexp.md): linear to exponentail interpolation 
* [loadnpy](opcodes/loadnpy.md): Load an array (of any number of dimensions) saved as a .npy file 
* [memview](opcodes/memview.md): Create a view into a table or another array 
* [mtro](opcodes/mtro.md): an accurate version of metro 
* [nametoinstrnum](opcodes/nametoinstrnum.md): Returns the number of a named instrument 
* [panstereo](opcodes/panstereo.md): Stereo signal balancer 
* [perlin3](opcodes/perlin3.md): gradient noise sound generator 
* [perlin3hash](opcodes/perlin3hash.md): non-deterministic gradient noise sound generator 
* [picksource](opcodes/picksource.md): Select one of multiple signals basen 
* [pread](opcodes/pread.md): Read pfield values from any active instrument instance 
* [presetinterp](opcodes/presetinterp.md): Interpolates between presets placed in a 2D plane 
* [pvscrest](opcodes/pvscrest.md): Compute the spectral crest value of a spectral signal. 
* [pvsentropy](opcodes/pvsentropy.md): Compute the entropy of a spectral signal. 
* [pvsflatness](opcodes/pvsflatness.md): Compute the flatness of a spectral signal. 
* [pvsmagsum](opcodes/pvsmagsum.md): Sum all magnitudes of the bins in a pv signal 
* [pvsmagsumn](opcodes/pvsmagsumn.md): Sum the magnitudes of the n loudest bins 
* [pvsrolloff](opcodes/pvsrolloff.md): Spectral rolloff point 
* [pyinf0](opcodes/pyinf0.md): fundamental (pitch) tracking using the probabilistic YIN method 
* [pwrite](opcodes/pwrite.md): Modify pfield values of an active instrument instance 
* [pwriten](opcodes/pwriten.md): Modify pfield values of an active instrument instance created via nstance 
* [ramptrig](opcodes/ramptrig.md): A triggerable ramp between 0 and 1 
* [ref](opcodes/ref.md): Get a reference to a variable 
* [refvalid](opcodes/refvalid.md): Queries if a reference is valid 
* [schmitt](opcodes/schmitt.md): A schmitt trigger (a comparator with hysteresis). 
* [setslice](opcodes/setslice.md): Set a slice of an array to a given value 
* [sigmdrive](opcodes/sigmdrive.md): Analog "soft clipping" distortion by applying non-linear transfer functions. 
* [standardchaos](opcodes/standardchaos.md): Standard map chaotic generator 
* [strmul](opcodes/strmul.md): Produce multiple copies of a string 
* [throwerror](opcodes/throwerror.md): Throws an error message at performance or init 
* [transpose](opcodes/transpose.md): Simple delay based pitch shifter inspired on faust's transpose 
* [uniqinstance](opcodes/uniqinstance.md): Return an fractional instrument number which is not in use 
* [vowelsdb](opcodes/vowelsdb.md): A database of vowel sounds 
* [weightedsum](opcodes/weightedsum.md): Weighted sum of multiple 1D arrays, or the rows of a 2D array 
* [zeroarray](opcodes/zeroarray.md): Zero all elements in an array 
* [zerocrossing](opcodes/zerocrossing.md): Outputs a frequency based on the number of zero-crossings per second. 


## poly

Multiple (parallel or sequential) instances of an opcode

* [poly](opcodes/poly.md): poly creates and controls multiple parallel version of an opcode 
* [polyseq](opcodes/polyseq.md): polyseq creates and controls multiple sequential version of an opcode 
* [poly0](opcodes/poly0.md): poly0 creates and controls multiple parallel version of an opcode with no outputs 
* [defer](opcodes/defer.md): Run an opcode at the end of current event 


## jsfx

jsfx support for csound

* [jsfx](opcodes/jsfx.md): Instantiates and runs a jsfx script 
* [jsfx_new](opcodes/jsfx_new.md): Instantiates a jsfx script 
* [jsfx_play](opcodes/jsfx_play.md): Processes audio through a jsfx script 
* [jsfx_getslider](opcodes/jsfx_getslider.md): Gets a slider value of a jsfx instance 
* [jsfx_setslider](opcodes/jsfx_setslider.md): Sets the slider values of a jsfx script 
* [tubeharmonics](opcodes/tubeharmonics.md): A distortion with control for odd/even harmonics 


## beosc

Band-enhanced oscillators implementing the sine+noise synthesis model

* [beosc](opcodes/beosc.md): Band-Enhanced Oscillator 
* [beadsynt](opcodes/beadsynt.md): Band-Enhanced Oscillator-Bank 
* [getrowlin](opcodes/getrowlin.md): opy a row from a 2D array or table, with interpolation between rows 
* [tabrowlin](opcodes/tabrowlin.md): Copy a row from an f-table to another, interpolating between rows 


## pitchtrack

Fundamental pitch tracking

* [pyin](opcodes/pyin.md): Fundamental tracking implementing the pYIN algorithm 



