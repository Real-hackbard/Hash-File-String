# :computer: Hash-File-String:

</br>

![Compiler](https://github.com/user-attachments/assets/a916143d-3f1b-4e1f-b1e0-1067ef9e0401) ![D7](https://github.com/user-attachments/assets/53ec9475-4e9f-4150-9037-6b95086fd181)  
![Components](https://github.com/user-attachments/assets/d6a7a7a4-f10e-4df1-9c4f-b4a1a8db7f0e) ![DCPCrypt2 pas](https://github.com/user-attachments/assets/997bf484-91ca-4aa4-8db6-90ad2ec3d7fc) <img src="https://github.com/user-attachments/assets/894b07b9-aa4e-4d15-9666-7fbc1fd5f302" />  
![Discription](https://github.com/user-attachments/assets/4a778202-1072-463a-bfa3-842226e300af) ![Hash File String](https://github.com/user-attachments/assets/276bf8f5-f00b-45d3-a5d1-f575af715dd6)  
![Last Update](https://github.com/user-attachments/assets/e1d05f21-2a01-4ecf-94f3-b7bdff4d44dd) <img src="https://github.com/user-attachments/assets/d6b58474-4ff4-4455-9240-6dd342ea6d09" />  
![License](https://github.com/user-attachments/assets/ff71a38b-8813-4a79-8774-09a2f3893b48) ![Freeware](https://github.com/user-attachments/assets/1fea2bbf-b296-4152-badd-e1cdae115c43)

</br>

HashLib! is a fast and flexible library for Delphi, where are implemented most of common hash algorithms. It provides easy to use low and high level functions. I decided to write this lib because of lack of such things for Delphi and quite a bad quality of them (this lib contais parts being rewritten in assembler). This library was written in Delphi (tested on Delphi5, Delphi6, Delphi7). Also it works fine in C++ Builder 4 (and it should work on newer verions). Source code is included and could be modified without any limitations.

</br></br>

![Hash](https://github.com/user-attachments/assets/12ed2b90-198c-4ee1-bf86-b42ddb452156)

</br>

### :speech_balloon: Implemented algorithms
* [MD2 (RFC1319), MD4 (RFC1320), MD5 (RFC1321)](https://de.wikipedia.org/wiki/Message-Digest_Algorithm_5)
* [SHA1(FIPS 180-1), SHA256, SHA384, SHA512 (FIPS PUB 180-2)](https://de.wikipedia.org/wiki/Secure_Hash_Algorithm)
* [Haval128, Haval160, Haval192, Haval224, Haval256](https://en.wikipedia.org/wiki/HAVAL) by Y. Zheng, J. Pieprzyk and J. Seberry
* [Gost (GOST R 34.11-94)](https://en.wikipedia.org/wiki/GOST_(hash_function))
* [Tiger128, Tiger160, Tiger192](https://en.wikipedia.org/wiki/Tiger_(hash_function)) by Ross Anderson and Eli Biham
* [RipeMD128, RipeMD160](https://de.wikipedia.org/wiki/RIPEMD-160) by Hans Dobbertin, Antoon Bosselaers, and Bart Preneel
* [CRC32, CRC32b](https://en.wikipedia.org/wiki/Cyclic_redundancy_check)
* [Adler32](https://en.wikipedia.org/wiki/Adler-32)

</br>

A hash function is any [function](https://en.wikipedia.org/wiki/Function_(mathematics)) that can be used to map [data](https://en.wikipedia.org/wiki/Data_(computer_science)) of arbitrary size to fixed-size values, though there are some hash functions that support variable-length output. The values returned by a hash function are called hash values, hash codes, (hash/message) digests, or simply hashes. The values are usually used to index a fixed-size table called a [hash table](https://en.wikipedia.org/wiki/Hash_table). Use of a hash function to index a hash table is called hashing or scatter-storage addressing.

Hash functions and their associated hash tables are used in data storage and retrieval applications to access data in a small and nearly constant time per retrieval. They require an amount of storage space only fractionally greater than the total space required for the data or records themselves. Hashing is a computationally- and storage-space-efficient form of data access that avoids the non-constant access time of ordered and unordered lists and structured trees, and the often-exponential storage requirements of direct access of state spaces of large or variable-length keys.

Use of hash functions relies on statistical properties of key and function interaction: worst-case behavior is intolerably bad but rare, and average-case behavior can be nearly optimal (minimal collision).


### :speech_balloon: CryptoAPI:
CryptoAPI unit provides common interface for using the algorithms.
### :speech_balloon: HashContext:
Before calling the low level functions hash context should be allocated.
You are not allowed modifying the IntData and HashType parts of the context!

```pascal
THashContext = record
    IntData: Pointer;      {Reserved for internal use} 
    HashType: LongWord;    {Hash type}                 
    lParam: LongWord;      {First Param}               
    wParam: LongWord;      {Second Param}
  end;
```

```pascal
{$DEFINE INCLUDE_FUTILS}        //Include file utils (HashFile, HashFilePartial)
{$DEFINE INCLUDE_MD}            //Include MD2, MD4, MD5
{$DEFINE INCLUDE_CRC}           //Include CRC32, CRC32b
{$DEFINE INCLUDE_ADLER}         //Include Adler32
{$DEFINE INCLUDE_GOST}          //Include Gost
{$DEFINE INCLUDE_HAVAL}         //Include Haval(128, 160, 192, 224, 256)
{$DEFINE INCLUDE_SHA}           //Include SHA1, SHA256, SHA384, SHA512
{$DEFINE INCLUDE_TIGER}         //Include Tiger128, Tiger160, Tiger192
{$DEFINE INCLUDE_RMD}           //Include RipeMD128, RipeMD160
```

```pascal
const
  HASH_INITIAL     = $100;              //Initial constant

  {Hash types}
  {$IFDEF INCLUDE_MD}
  HASH_MD2         = HASH_INITIAL + $1;
  HASH_MD4         = HASH_INITIAL + $2;
  HASH_MD5         = HASH_INITIAL + $3;
  {$ENDIF}
  {$IFDEF INCLUDE_CRC}
  HASH_CRC32       = HASH_INITIAL + $4;
  HASH_CRC32B      = HASH_INITIAL + $5;
  {$ENDIF}
  {$IFDEF INCLUDE_ADLER}
  HASH_ADLER32     = HASH_INITIAL + $6;
  {$ENDIF}
  {$IFDEF INCLUDE_GOST}
  HASH_GOST        = HASH_INITIAL + $7;
  {$ENDIF}
  {$IFDEF INCLUDE_HAVAL}
  HASH_HAVAL128     = HASH_INITIAL + $8;
  HASH_HAVAL160     = HASH_INITIAL + $9;
  HASH_HAVAL192     = HASH_INITIAL + $A;
  HASH_HAVAL224     = HASH_INITIAL + $B;
  HASH_HAVAL256     = HASH_INITIAL + $C;
  {$ENDIF}
  {$IFDEF INCLUDE_SHA}
  HASH_SHA1         = HASH_INITIAL + $D;
  HASH_SHA256       = HASH_INITIAL + $E;
  HASH_SHA384       = HASH_INITIAL + $F;
  HASH_SHA512       = HASH_INITIAL + $10;
  {$ENDIF}
  {$IFDEF INCLUDE_TIGER}
  HASH_TIGER128     = HASH_INITIAL + $11;
  HASH_TIGER160     = HASH_INITIAL + $12;
  HASH_TIGER192     = HASH_INITIAL + $13;
  {$ENDIF}
  {$IFDEF INCLUDE_RMD}
  HASH_RIPEMD128    = HASH_INITIAL + $14;
  HASH_RIPEMD160    = HASH_INITIAL + $15;
  {$ENDIF}
```

</br>

### :wrench: Availble hash types:
* HASH_MD2, HASH_MD4, HASH_MD5,
* HASH_CRC32, HASH_CRC32B,
* HASH_ADLER32,
* HASH_GOST,
* HASH_HAVAL128, HASH_HAVAL160,
* HASH_HAVAL192, HASH_HAVAL224,
* HASH_HAVAL256,
* HASH_SHA1, HASH_SHA256, HASH_SHA384, HASH_SHA512,
* HASH_TIGER128, HASH_TIGER160, HASH_TIGER192,
* HASH_RIPEMD128, HASH_RIPEMD160.

</br>

### :wrench: Low-level functions:
function HashInit(Context: PHashContext; HashType: LongWord): LongWord;
First of all you have to initialize hash context by calling the HashInit function. If everything is ok, function returns HASH_NOERROR, otherwise you can call the HashErrorToStr function to understand the error. After calling HashInit you can change lParam and wParam: in HASH_HAVAL(128-256) and HASH_TIGER(128-192) you can set lParam to specify number of passes to use (default 3).

function HashUpdate(Context: PHashContext; SrcBuf: Pointer; BufLen: LongWord): LongWord;
Every byte of the data buffer should be passed through HashUpdate function. SrcBuf -- pointer to source buffer (or only the part of it), BufLen is the length of this buffer/part. If everything is ok, function returns HASH_NOERROR.

function HashFinal(Context: PHashContext; var DestHash: String): LongWord;
After calling the HashInit function you MUST call HashFinal function to free used data (Context isn't freed). If everything is ok, then hash of the buffer is stored in the DestHash string and HASH_NOERROR is returned. You shouldn't finalize initialized context more the one time.

So, low level hashing consists of 3 parts: Initializing, Updating and Finalizing.

### :speech_balloon: Example:
```pascal
  uses
    CryptoAPI;
  <......>
  procedure TestHash;
  var
    buf: array[0..2] of Char;   //Source buffer
    ctx: THashContext;          //Hash context
    ret: LongWord;              //Error status
    S: String;                  //String for hash
  begin
    buf[0] := 'a'; buf[1] := 'b'; buf[2] := 'c'; //store abc in the buffer
    HashInit(@ctx, HASH_SHA1);  //Initialize
    HashUpdate(@ctx, @buf, 3);  //Update the whole buffer
    {
      equivalent to:
      HashUpdate(@ctx, @(buf[0]), 1); //Update first byte ('a')
      HashUpdate(@ctx, @(buf[1]), 1); //Update second byte ('b')
      HashUpdate(@ctx, @(buf[2]), 1); //Update third byte ('c')
      equivalent to:
      HashUpdate(@ctx, @(buf[0]), 1); //Update first byte ('a')
      HashUpdate(@ctx, @(buf[1]), 2); //Update last two byts ('bc')
    }
    HashFinal(@ctx, S);         //Finalize
    Memo1.Lines.Add(S);         //in this case S = a9993e364706816aba3e25717850c26c9cd0d89d, this is a hash of 'abc'
  end;
```

</br>

### High-level functions:
function HashStr(HashType: LongWord; SrcStr: String; var DestHash: String): LongWord;
Get hash of a string, where SrcStr is the source string. DestHash receives hash of this string.

function HashBuf(HashType: LongWord; SrcBuf: Pointer; BufLen: LongWord; var DestHash: String): LongWord;
Get hash of a buffer, where SrcStr is the source buffer and BufLen -- length of this buffer.

function HashFile(HashType: LongWord; FileName: String; var DestHash: String): LongWord;
Get hash of a file, FileName -- path to file ('C:\file.txt').

function HashFilePartial(HashType: LongWord; FileName: String; FlOffsetLow, FlOffsetHigh: LongWord; var DestHash: String): LongWord;
Get hash of a part of the file, where FlOffetLow position of the first byte to hash from and FlOffsetHigh is the end position.

Return values of theese function are the same as in low level.

### :speech_balloon: Example:
```pascal
  uses
    CryptoAPI;
  <......>
  procedure TestHash2;
  var
    S: String;
    ret: LongWord;
  begin
    ret := HashStr(HASH_SHA1, 'abc', S);
    if ret <> HASH_NOERROR then
      Memo1.Lines.Add(HashErrorToStr(ret))
    else
      Memo1.Lines.Add(S);
  end;
```

</br>

### Functions and Constants:
function HashErrorToStr(Error: LongWord): String;
This function converts decimal Error returned by hash function to it's string representation.

Use HASH_MAX_TYPES constant to get current amount of availbe algorithms.

function EnumHashTypes(StoreToArr: Pointer; MaxItems: LongWord): LongWord;
StoreToArray is a pointer to array of LongWord which receives all avaible HashTypes, maximum number of elements in this array should be passed through the MaxItems param. Number of elements stored in StoreToArr is returned as a result.

### :speech_balloon: Example:
```pascal
  uses
    CryptoAPI;
  <......>
  procedure DoSomething;
  var
    i, HAv: LongWord;
    EnumArray: array[0..HASH_MAX_TYPES - 1] of LongWord;  
  begin
    HAv := EnumHashTypes(@EnumArray, SizeOf(EnumArray));
    for i := 0 to HAv - 1 do
    begin
      { 
        Do something with each HashType (EnumArray[i])
      }
    end;
  end;
```

</br>

# :computer: Hash file & string new VCL

<br>

![Compiler](https://github.com/user-attachments/assets/a916143d-3f1b-4e1f-b1e0-1067ef9e0401) ![10 Seattle](https://github.com/user-attachments/assets/c70b7f21-688a-4239-87c9-9a03a8ff25ab) ![10 1 Berlin](https://github.com/user-attachments/assets/bdcd48fc-9f09-4830-b82e-d38c20492362) ![10 2 Tokyo](https://github.com/user-attachments/assets/5bdb9f86-7f44-4f7e-aed2-dd08de170bd5) ![10 3 Rio](https://github.com/user-attachments/assets/e7d09817-54b6-4d71-a373-22ee179cd49c)  ![10 4 Sydney](https://github.com/user-attachments/assets/e75342ca-1e24-4a7e-8fe3-ce22f307d881) ![11 Alexandria](https://github.com/user-attachments/assets/64f150d0-286a-4edd-acab-9f77f92d68ad) ![12 Athens](https://github.com/user-attachments/assets/59700807-6abf-4e6d-9439-5dc70fc0ceca)  

### :wrench: Calculating;
* [SHA1](https://en.wikipedia.org/wiki/SHA-1)
* [SHA224](https://en.wikipedia.org/wiki/SHA-2)
* [SHA256](https://www.blockwiki.org/sha256?lang=en)
* [SHA384](https://www.hashgenerator.de/en/docs/algorithms/sha-2/what-is-sha-384/)
* [SHA512](https://www.hashgenerator.de/en/docs/algorithms/sha-2/what-is-sha-512/)
* SHA512 (224)
* SHA512 (256)
* [MD5](https://en.wikipedia.org/wiki/MD5)
* [FNV 32-bit](https://en.wikipedia.org/wiki/Fowler%E2%80%93Noll%E2%80%93Vo_hash_function) (string & value)
* [Bob Jenkins](https://en.wikipedia.org/wiki/Jenkins_hash_function) (string, Value A & B)

<br>

<img width="700" height="494" alt="Hash calculate" src="https://github.com/user-attachments/assets/0a81ed06-6667-417a-872a-dff0546185af" />

### :wrench: Functions:
* Full unicode support
* Upper/lower case
* Export values to file

<br>

### :speech_balloon: Bob Jenkins hash function:
The Jenkins hash functions are a family of [non-cryptographic hash functions](https://en.wikipedia.org/wiki/Non-cryptographic_hash_function) for multi-byte keys designed by Bob Jenkins. The first one was formally published in 1997.

The non-cryptographic hash functions (NCHFs) are hash functions intended for applications that do not need the rigorous security requirements of the [cryptographic hash functions](https://en.wikipedia.org/wiki/Cryptographic_hash_function) (e.g., preimage resistance) and therefore can be faster and less resource-intensive. Typical examples of CPU-optimized non-cryptographic hashes include FNV-1a and [Murmur3](https://en.wikipedia.org/wiki/MurmurHash). Some non-cryptographic hash functions are used in cryptographic applications (usually in combination with other cryptographic primitives); in this case they are described as universal hash functions.

### :speech_balloon: Fowler–Noll–Vo hash function:
Fowler–Noll–Vo (or FNV) is a non-cryptographic hash function created by Glenn Fowler, [Landon Curt Noll](https://en.wikipedia.org/wiki/Landon_Curt_Noll), and Kiem-Phong Vo.

The basis of the FNV hash algorithm was taken from an idea sent as reviewer comments to the [IEEE POSIX P1003.2](https://en.wikipedia.org/wiki/POSIX) committee by Glenn Fowler and Phong Vo in 1991. In a subsequent ballot round, Landon Curt Noll improved on their algorithm. In an email message to Noll, they named it the Fowler/Noll/Vo or FNV hash.

As an example, consider the 64-bit FNV-1 hash:
* All variables, except for byte_of_data, are 64-bit unsigned integers.
* The variable, byte_of_data, is an 8-bit unsigned integer.
* The FNV_offset_basis is the 64-bit value: 14695981039346656037 (in hex, 0xcbf29ce484222325).
* The FNV_prime is the 64-bit value 1099511628211 (in hex, 0x100000001b3).
* The multiply returns the lower 64 bits of the product.
* The XOR is an 8-bit operation that modifies only the lower 8-bits of the hash value.
* The hash value returned is a 64-bit unsigned integer.

<br><br>

# :speech_balloon: HashLib! testing
I've made a unit(HashTest.pas) which helps with testing the whole library for proper working.

function HashTestLibrary: LongWord;
This function verifies every hash algorithm and returns HASH_NOERROR if there are no errors, otherwise you can understand happend error by calling HashErrorToStr function with the return value.

function HashTestHash(HashType: LongWord): LongWord;
This function verifies specified algorithm and returns error status as in HashTestLibrary.

It's strongly recommended to test algorithms before using them.

Size & perfomance issues
You can remove {$DEFINE INCLUDE_...$} lines from CryptoAPI unit if you don't use this algorithm, it will strongly reduce filesize, also pay attention on comments in source files: some files contain {$DEFINE USE_ASM} line in the header, it's possible to remove theese lines but it will decrease the overal perfomance of some algorithms.
