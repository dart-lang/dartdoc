(function dartProgram(){function copyProperties(a,b){var s=Object.keys(a)
for(var r=0;r<s.length;r++){var q=s[r]
b[q]=a[q]}}function mixinPropertiesHard(a,b){var s=Object.keys(a)
for(var r=0;r<s.length;r++){var q=s[r]
if(!b.hasOwnProperty(q)){b[q]=a[q]}}}function mixinPropertiesEasy(a,b){Object.assign(b,a)}var z=function(){var s=function(){}
s.prototype={p:{}}
var r=new s()
if(!(Object.getPrototypeOf(r)&&Object.getPrototypeOf(r).p===s.prototype.p))return false
try{if(typeof navigator!="undefined"&&typeof navigator.userAgent=="string"&&navigator.userAgent.indexOf("Chrome/")>=0)return true
if(typeof version=="function"&&version.length==0){var q=version()
if(/^\d+\.\d+\.\d+\.\d+$/.test(q))return true}}catch(p){}return false}()
function inherit(a,b){a.prototype.constructor=a
a.prototype["$i"+a.name]=a
if(b!=null){if(z){Object.setPrototypeOf(a.prototype,b.prototype)
return}var s=Object.create(b.prototype)
copyProperties(a.prototype,s)
a.prototype=s}}function inheritMany(a,b){for(var s=0;s<b.length;s++){inherit(b[s],a)}}function mixinEasy(a,b){mixinPropertiesEasy(b.prototype,a.prototype)
a.prototype.constructor=a}function mixinHard(a,b){mixinPropertiesHard(b.prototype,a.prototype)
a.prototype.constructor=a}function lazy(a,b,c,d){var s=a
a[b]=s
a[c]=function(){if(a[b]===s){a[b]=d()}a[c]=function(){return this[b]}
return a[b]}}function lazyFinal(a,b,c,d){var s=a
a[b]=s
a[c]=function(){if(a[b]===s){var r=d()
if(a[b]!==s){A.kw(b)}a[b]=r}var q=a[b]
a[c]=function(){return q}
return q}}function makeConstList(a,b){if(b!=null)A.j(a,b)
a.$flags=7
return a}function convertToFastObject(a){function t(){}t.prototype=a
new t()
return a}function convertAllToFastObject(a){for(var s=0;s<a.length;++s){convertToFastObject(a[s])}}var y=0
function instanceTearOffGetter(a,b){var s=null
return a?function(c){if(s===null)s=A.f0(b)
return new s(c,this)}:function(){if(s===null)s=A.f0(b)
return new s(this,null)}}function staticTearOffGetter(a){var s=null
return function(){if(s===null)s=A.f0(a).prototype
return s}}var x=0
function tearOffParameters(a,b,c,d,e,f,g,h,i,j){if(typeof h=="number"){h+=x}return{co:a,iS:b,iI:c,rC:d,dV:e,cs:f,fs:g,fT:h,aI:i||0,nDA:j}}function installStaticTearOff(a,b,c,d,e,f,g,h){var s=tearOffParameters(a,true,false,c,d,e,f,g,h,false)
var r=staticTearOffGetter(s)
a[b]=r}function installInstanceTearOff(a,b,c,d,e,f,g,h,i,j){c=!!c
var s=tearOffParameters(a,false,c,d,e,f,g,h,i,!!j)
var r=instanceTearOffGetter(c,s)
a[b]=r}function setOrUpdateInterceptorsByTag(a){var s=v.interceptorsByTag
if(!s){v.interceptorsByTag=a
return}copyProperties(a,s)}function setOrUpdateLeafTags(a){var s=v.leafTags
if(!s){v.leafTags=a
return}copyProperties(a,s)}function updateTypes(a){var s=v.types
var r=s.length
s.push.apply(s,a)
return r}function updateHolder(a,b){copyProperties(b,a)
return a}var hunkHelpers=function(){var s=function(a,b,c,d,e){return function(f,g,h,i){return installInstanceTearOff(f,g,a,b,c,d,[h],i,e,false)}},r=function(a,b,c,d){return function(e,f,g,h){return installStaticTearOff(e,f,a,b,c,[g],h,d)}}
return{inherit:inherit,inheritMany:inheritMany,mixin:mixinEasy,mixinHard:mixinHard,installStaticTearOff:installStaticTearOff,installInstanceTearOff:installInstanceTearOff,_instance_0u:s(0,0,null,["$0"],0),_instance_1u:s(0,1,null,["$1"],0),_instance_2u:s(0,2,null,["$2"],0),_instance_0i:s(1,0,null,["$0"],0),_instance_1i:s(1,1,null,["$1"],0),_instance_2i:s(1,2,null,["$2"],0),_static_0:r(0,null,["$0"],0),_static_1:r(1,null,["$1"],0),_static_2:r(2,null,["$2"],0),makeConstList:makeConstList,lazy:lazy,lazyFinal:lazyFinal,updateHolder:updateHolder,convertToFastObject:convertToFastObject,updateTypes:updateTypes,setOrUpdateInterceptorsByTag:setOrUpdateInterceptorsByTag,setOrUpdateLeafTags:setOrUpdateLeafTags}}()
function initializeDeferredHunk(a){x=v.types.length
a(hunkHelpers,v,w,$)}var J={
f5(a,b,c,d){return{i:a,p:b,e:c,x:d}},
f2(a){var s,r,q,p,o,n="_$dart_js",m=a[v.dispatchPropertyName]
if(m==null)if($.f3==null){A.kj()
m=a[v.dispatchPropertyName]}if(m!=null){s=m.p
if(!1===s)return m.i
if(!0===s)return a
r=Object.getPrototypeOf(a)
if(s===r)return m.i
if(m.e===r)throw A.a(A.fy("Return interceptor for "+A.l(s(a,m))))}q=a.constructor
if(q==null)p=null
else{o=$.dm
if(o==null)o=$.dm=A.e6(n)
p=q[o]}if(p!=null)return p
p=A.ko(a)
if(p!=null)return p
if(typeof a=="function")return B.H
s=Object.getPrototypeOf(a)
if(s==null)return B.r
if(s===Object.prototype)return B.r
if(typeof q=="function"){o=$.dm
if(o==null)o=$.dm=A.e6(n)
Object.defineProperty(q,o,{value:B.j,enumerable:false,writable:true,configurable:true})
return B.j}return B.j},
i6(a,b){if(a<0||a>4294967295)throw A.a(A.F(a,0,4294967295,"length",null))
return J.i7(new Array(a),b)},
i7(a,b){var s=A.j(a,b.j("n<0>"))
s.$flags=1
return s},
i8(a,b){return J.hL(a,b)},
fi(a){if(a<256)switch(a){case 9:case 10:case 11:case 12:case 13:case 32:case 133:case 160:return!0
default:return!1}switch(a){case 5760:case 8192:case 8193:case 8194:case 8195:case 8196:case 8197:case 8198:case 8199:case 8200:case 8201:case 8202:case 8232:case 8233:case 8239:case 8287:case 12288:case 65279:return!0
default:return!1}},
i9(a,b){var s,r
for(s=a.length;b<s;){r=a.charCodeAt(b)
if(r!==32&&r!==13&&!J.fi(r))break;++b}return b},
ia(a,b){var s,r
for(;b>0;b=s){s=b-1
r=a.charCodeAt(s)
if(r!==32&&r!==13&&!J.fi(r))break}return b},
ar(a){if(typeof a=="number"){if(Math.floor(a)==a)return J.aZ.prototype
return J.bS.prototype}if(typeof a=="string")return J.a4.prototype
if(a==null)return J.b_.prototype
if(typeof a=="boolean")return J.bR.prototype
if(Array.isArray(a))return J.n.prototype
if(typeof a!="object"){if(typeof a=="function")return J.a5.prototype
if(typeof a=="symbol")return J.b3.prototype
if(typeof a=="bigint")return J.b1.prototype
return a}if(a instanceof A.k)return a
return J.f2(a)},
e4(a){if(typeof a=="string")return J.a4.prototype
if(a==null)return a
if(Array.isArray(a))return J.n.prototype
if(typeof a!="object"){if(typeof a=="function")return J.a5.prototype
if(typeof a=="symbol")return J.b3.prototype
if(typeof a=="bigint")return J.b1.prototype
return a}if(a instanceof A.k)return a
return J.f2(a)},
e5(a){if(a==null)return a
if(Array.isArray(a))return J.n.prototype
if(typeof a!="object"){if(typeof a=="function")return J.a5.prototype
if(typeof a=="symbol")return J.b3.prototype
if(typeof a=="bigint")return J.b1.prototype
return a}if(a instanceof A.k)return a
return J.f2(a)},
kb(a){if(typeof a=="number")return J.b0.prototype
if(typeof a=="string")return J.a4.prototype
if(a==null)return a
if(!(a instanceof A.k))return J.ak.prototype
return a},
kc(a){if(typeof a=="string")return J.a4.prototype
if(a==null)return a
if(!(a instanceof A.k))return J.ak.prototype
return a},
u(a,b){if(a==null)return b==null
if(typeof a!="object")return b!=null&&a===b
return J.ar(a).G(a,b)},
hI(a,b){if(typeof b==="number")if(Array.isArray(a)||typeof a=="string"||A.hi(a,a[v.dispatchPropertyName]))if(b>>>0===b&&b<a.length)return a[b]
return J.e4(a).k(a,b)},
hJ(a,b,c){if(typeof b==="number")if((Array.isArray(a)||A.hi(a,a[v.dispatchPropertyName]))&&!(a.$flags&2)&&b>>>0===b&&b<a.length)return a[b]=c
return J.e5(a).q(a,b,c)},
hK(a,b){return J.e5(a).a2(a,b)},
hL(a,b){return J.kb(a).a3(a,b)},
f7(a,b){return J.e5(a).E(a,b)},
a2(a){return J.ar(a).gn(a)},
aR(a){return J.e5(a).gB(a)},
a3(a){return J.e4(a).gl(a)},
hM(a){return J.ar(a).gt(a)},
U(a){return J.ar(a).h(a)},
hN(a){return J.kc(a).c9(a)},
bP:function bP(){},
bR:function bR(){},
b_:function b_(){},
b2:function b2(){},
a6:function a6(){},
c5:function c5(){},
ak:function ak(){},
a5:function a5(){},
b1:function b1(){},
b3:function b3(){},
n:function n(a){this.$ti=a},
bQ:function bQ(){},
cK:function cK(a){this.$ti=a},
Q:function Q(a,b,c){var _=this
_.a=a
_.b=b
_.c=0
_.d=null
_.$ti=c},
b0:function b0(){},
aZ:function aZ(){},
bS:function bS(){},
a4:function a4(){}},A={es:function es(){},
hQ(a,b,c){if(t.U.b(a))return new A.bm(a,b.j("@<0>").D(c).j("bm<1,2>"))
return new A.ae(a,b.j("@<0>").D(c).j("ae<1,2>"))},
fk(a){return new A.bU("Field '"+a+"' has been assigned during initialization.")},
e7(a){var s,r=a^48
if(r<=9)return r
s=a|32
if(97<=s&&s<=102)return s-87
return-1},
a9(a,b){a=a+b&536870911
a=a+((a&524287)<<10)&536870911
return a^a>>>6},
ez(a){a=a+((a&67108863)<<3)&536870911
a^=a>>>11
return a+((a&16383)<<15)&536870911},
f_(a,b,c){return a},
f4(a){var s,r
for(s=$.ap.length,r=0;r<s;++r)if(a===$.ap[r])return!0
return!1},
fh(){return new A.bh("No element")},
aa:function aa(){},
bJ:function bJ(a,b){this.a=a
this.$ti=b},
ae:function ae(a,b){this.a=a
this.$ti=b},
bm:function bm(a,b){this.a=a
this.$ti=b},
bl:function bl(){},
W:function W(a,b){this.a=a
this.$ti=b},
bU:function bU(a){this.a=a},
bK:function bK(a){this.a=a},
cT:function cT(){},
c:function c(){},
L:function L(){},
aw:function aw(a,b,c){var _=this
_.a=a
_.b=b
_.c=0
_.d=null
_.$ti=c},
aj:function aj(a,b,c){this.a=a
this.b=b
this.$ti=c},
az:function az(a,b){this.a=a
this.$ti=b},
c3:function c3(a){this.a=a
this.b=null},
aY:function aY(){},
cb:function cb(){},
aB:function aB(){},
bB:function bB(){},
hW(){throw A.a(A.bj("Cannot modify unmodifiable Map"))},
hp(a){var s=A.ho(a)
if(s!=null)return s
return"minified:"+a},
hi(a,b){var s
if(b!=null){s=b.x
if(s!=null)return s}return t.p.b(a)},
l(a){var s
if(typeof a=="string")return a
if(typeof a=="number"){if(a!==0)return""+a}else if(!0===a)return"true"
else if(!1===a)return"false"
else if(a==null)return"null"
s=J.U(a)
return s},
c6(a){var s,r=$.fn
if(r==null)r=$.fn=Symbol("identityHashCode")
s=a[r]
if(s==null){s=Math.random()*0x3fffffff|0
a[r]=s}return s},
fo(a,b){var s,r=/^\s*[+-]?((0x[a-f0-9]+)|(\d+)|([a-z0-9]+))\s*$/i.exec(a)
if(r==null)return null
s=r[3]
if(s!=null)return parseInt(a,10)
if(r[2]!=null)return parseInt(a,16)
return null},
c7(a){var s,r,q,p
if(a instanceof A.k)return A.G(A.aP(a),null)
s=J.ar(a)
if(s===B.G||s===B.I||t.A.b(a)){r=B.n(a)
if(r!=="Object"&&r!=="")return r
q=a.constructor
if(typeof q=="function"){p=q.name
if(typeof p=="string"&&p!=="Object"&&p!=="")return p}}return A.G(A.aP(a),null)},
fp(a){var s,r,q
if(a==null||typeof a=="number"||A.eT(a))return J.U(a)
if(typeof a=="string")return JSON.stringify(a)
if(a instanceof A.af)return a.h(0)
if(a instanceof A.br)return a.aQ(!0)
s=$.hH()
for(r=0;r<1;++r){q=s[r].ca(a)
if(q!=null)return q}return"Instance of '"+A.c7(a)+"'"},
ih(a,b,c){var s,r,q,p
if(c<=500&&b===0&&c===a.length)return String.fromCharCode.apply(null,a)
for(s=b,r="";s<c;s=q){q=s+500
p=q<c?q:c
r+=String.fromCharCode.apply(null,a.subarray(s,p))}return r},
a7(a){var s
if(0<=a){if(a<=65535)return String.fromCharCode(a)
if(a<=1114111){s=a-65536
return String.fromCharCode((B.b.ai(s,10)|55296)>>>0,s&1023|56320)}}throw A.a(A.F(a,0,1114111,null,null))},
ig(a){var s=a.$thrownJsError
if(s==null)return null
return A.aO(s)},
fq(a,b){var s
if(a.$thrownJsError==null){s=new Error()
A.w(a,s)
a.$thrownJsError=s
s.stack=b.h(0)}},
f1(a,b){var s,r="index"
if(!A.h2(b))return new A.I(!0,b,r,null)
s=J.a3(a)
if(b<0||b>=s)return A.ep(b,s,a,r)
return new A.bd(null,null,!0,b,r,"Value not in range")},
k8(a,b,c){if(a>c)return A.F(a,0,c,"start",null)
if(b!=null)if(b<a||b>c)return A.F(b,a,c,"end",null)
return new A.I(!0,b,"end",null)},
k2(a){return new A.I(!0,a,null,null)},
a(a){return A.w(a,new Error())},
w(a,b){var s
if(a==null)a=new A.Y()
b.dartException=a
s=A.kx
if("defineProperty" in Object){Object.defineProperty(b,"message",{get:s})
b.name=""}else b.toString=s
return b},
kx(){return J.U(this.dartException)},
at(a,b){throw A.w(a,b==null?new Error():b)},
O(a,b,c){var s
if(b==null)b=0
if(c==null)c=0
s=Error()
A.at(A.jn(a,b,c),s)},
jn(a,b,c){var s,r,q,p,o,n,m,l,k
if(typeof b=="string")s=b
else{r="[]=;add;removeWhere;retainWhere;removeRange;setRange;setInt8;setInt16;setInt32;setUint8;setUint16;setUint32;setFloat32;setFloat64".split(";")
q=r.length
p=b
if(p>q){c=p/q|0
p%=q}s=r[p]}o=typeof c=="string"?c:"modify;remove from;add to".split(";")[c]
n=t.j.b(a)?"list":"ByteData"
m=a.$flags|0
l="a "
if((m&4)!==0)k="constant "
else if((m&2)!==0){k="unmodifiable "
l="an "}else k=(m&1)!==0?"fixed-length ":""
return new A.bi("'"+s+"': Cannot "+o+" "+l+k+n)},
N(a){throw A.a(A.ag(a))},
Z(a){var s,r,q,p,o,n
a=A.hn(a.replace(String({}),"$receiver$"))
s=a.match(/\\\$[a-zA-Z]+\\\$/g)
if(s==null)s=A.j([],t.s)
r=s.indexOf("\\$arguments\\$")
q=s.indexOf("\\$argumentsExpr\\$")
p=s.indexOf("\\$expr\\$")
o=s.indexOf("\\$method\\$")
n=s.indexOf("\\$receiver\\$")
return new A.cW(a.replace(new RegExp("\\\\\\$arguments\\\\\\$","g"),"((?:x|[^x])*)").replace(new RegExp("\\\\\\$argumentsExpr\\\\\\$","g"),"((?:x|[^x])*)").replace(new RegExp("\\\\\\$expr\\\\\\$","g"),"((?:x|[^x])*)").replace(new RegExp("\\\\\\$method\\\\\\$","g"),"((?:x|[^x])*)").replace(new RegExp("\\\\\\$receiver\\\\\\$","g"),"((?:x|[^x])*)"),r,q,p,o,n)},
cX(a){return function($expr$){var $argumentsExpr$="$arguments$"
try{$expr$.$method$($argumentsExpr$)}catch(s){return s.message}}(a)},
fx(a){return function($expr$){try{$expr$.$method$}catch(s){return s.message}}(a)},
et(a,b){var s=b==null,r=s?null:b.method
return new A.bT(a,r,s?null:b.receiver)},
au(a){if(a==null)return new A.cR(a)
if(a instanceof A.aX)return A.ad(a,a.a)
if(typeof a!=="object")return a
if("dartException" in a)return A.ad(a,a.dartException)
return A.k1(a)},
ad(a,b){if(t.C.b(b))if(b.$thrownJsError==null)b.$thrownJsError=a
return b},
k1(a){var s,r,q,p,o,n,m,l,k,j,i,h,g
if(!("message" in a))return a
s=a.message
if("number" in a&&typeof a.number=="number"){r=a.number
q=r&65535
if((B.b.ai(r,16)&8191)===10)switch(q){case 438:return A.ad(a,A.et(A.l(s)+" (Error "+q+")",null))
case 445:case 5007:A.l(s)
return A.ad(a,new A.bc())}}if(a instanceof TypeError){p=$.hr()
o=$.hs()
n=$.ht()
m=$.hu()
l=$.hx()
k=$.hy()
j=$.hw()
$.hv()
i=$.hA()
h=$.hz()
g=p.C(s)
if(g!=null)return A.ad(a,A.et(s,g))
else{g=o.C(s)
if(g!=null){g.method="call"
return A.ad(a,A.et(s,g))}else if(n.C(s)!=null||m.C(s)!=null||l.C(s)!=null||k.C(s)!=null||j.C(s)!=null||m.C(s)!=null||i.C(s)!=null||h.C(s)!=null)return A.ad(a,new A.bc())}return A.ad(a,new A.ca(typeof s=="string"?s:""))}if(a instanceof RangeError){if(typeof s=="string"&&s.indexOf("call stack")!==-1)return new A.bg()
s=function(b){try{return String(b)}catch(f){}return null}(a)
return A.ad(a,new A.I(!1,null,null,typeof s=="string"?s.replace(/^RangeError:\s*/,""):s))}if(typeof InternalError=="function"&&a instanceof InternalError)if(typeof s=="string"&&s==="too much recursion")return new A.bg()
return a},
aO(a){var s
if(a instanceof A.aX)return a.b
if(a==null)return new A.bs(a)
s=a.$cachedTrace
if(s!=null)return s
s=new A.bs(a)
if(typeof a==="object")a.$cachedTrace=s
return s},
hk(a){if(a==null)return J.a2(a)
if(typeof a=="object")return A.c6(a)
return J.a2(a)},
ka(a,b){var s,r,q,p=a.length
for(s=0;s<p;s=q){r=s+1
q=r+1
b.q(0,a[s],a[r])}return b},
jC(a,b,c,d,e,f){switch(b){case 0:return a.$0()
case 1:return a.$1(c)
case 2:return a.$2(c,d)
case 3:return a.$3(c,d,e)
case 4:return a.$4(c,d,e,f)}throw A.a(new A.d9("Unsupported number of arguments for wrapped closure"))},
aN(a,b){var s=a.$identity
if(!!s)return s
s=A.k6(a,b)
a.$identity=s
return s},
k6(a,b){var s
switch(b){case 0:s=a.$0
break
case 1:s=a.$1
break
case 2:s=a.$2
break
case 3:s=a.$3
break
case 4:s=a.$4
break
default:s=null}if(s!=null)return s.bind(a)
return function(c,d,e){return function(f,g,h,i){return e(c,d,f,g,h,i)}}(a,b,A.jC)},
hV(a2){var s,r,q,p,o,n,m,l,k,j,i=a2.co,h=a2.iS,g=a2.iI,f=a2.nDA,e=a2.aI,d=a2.fs,c=a2.cs,b=d[0],a=c[0],a0=i[b],a1=a2.fT
a1.toString
s=h?Object.create(new A.cU().constructor.prototype):Object.create(new A.aS(null,null).constructor.prototype)
s.$initialize=s.constructor
r=h?function static_tear_off(){this.$initialize()}:function tear_off(a3,a4){this.$initialize(a3,a4)}
s.constructor=r
r.prototype=s
s.$_name=b
s.$_target=a0
q=!h
if(q)p=A.fe(b,a0,g,f)
else{s.$static_name=b
p=a0}s.$S=A.hR(a1,h,g)
s[a]=p
for(o=p,n=1;n<d.length;++n){m=d[n]
if(typeof m=="string"){l=i[m]
k=m
m=l}else k=""
j=c[n]
if(j!=null){if(q)m=A.fe(k,m,g,f)
s[j]=m}if(n===e)o=m}s.$C=o
s.$R=a2.rC
s.$D=a2.dV
return r},
hR(a,b,c){if(typeof a=="number")return a
if(typeof a=="string"){if(b)throw A.a("Cannot compute signature for static tearoff.")
return function(d,e){return function(){return e(this,d)}}(a,A.hO)}throw A.a("Error in functionType of tearoff")},
hS(a,b,c,d){var s=A.fd
switch(b?-1:a){case 0:return function(e,f){return function(){return f(this)[e]()}}(c,s)
case 1:return function(e,f){return function(g){return f(this)[e](g)}}(c,s)
case 2:return function(e,f){return function(g,h){return f(this)[e](g,h)}}(c,s)
case 3:return function(e,f){return function(g,h,i){return f(this)[e](g,h,i)}}(c,s)
case 4:return function(e,f){return function(g,h,i,j){return f(this)[e](g,h,i,j)}}(c,s)
case 5:return function(e,f){return function(g,h,i,j,k){return f(this)[e](g,h,i,j,k)}}(c,s)
default:return function(e,f){return function(){return e.apply(f(this),arguments)}}(d,s)}},
fe(a,b,c,d){if(c)return A.hU(a,b,d)
return A.hS(b.length,d,a,b)},
hT(a,b,c,d){var s=A.fd,r=A.hP
switch(b?-1:a){case 0:throw A.a(new A.c8("Intercepted function with no arguments."))
case 1:return function(e,f,g){return function(){return f(this)[e](g(this))}}(c,r,s)
case 2:return function(e,f,g){return function(h){return f(this)[e](g(this),h)}}(c,r,s)
case 3:return function(e,f,g){return function(h,i){return f(this)[e](g(this),h,i)}}(c,r,s)
case 4:return function(e,f,g){return function(h,i,j){return f(this)[e](g(this),h,i,j)}}(c,r,s)
case 5:return function(e,f,g){return function(h,i,j,k){return f(this)[e](g(this),h,i,j,k)}}(c,r,s)
case 6:return function(e,f,g){return function(h,i,j,k,l){return f(this)[e](g(this),h,i,j,k,l)}}(c,r,s)
default:return function(e,f,g){return function(){var q=[g(this)]
Array.prototype.push.apply(q,arguments)
return e.apply(f(this),q)}}(d,r,s)}},
hU(a,b,c){var s,r
if($.fb==null)$.fb=A.fa("interceptor")
if($.fc==null)$.fc=A.fa("receiver")
s=b.length
r=A.hT(s,c,a,b)
return r},
f0(a){return A.hV(a)},
hO(a,b){return A.bx(v.typeUniverse,A.aP(a.a),b)},
fd(a){return a.a},
hP(a){return a.b},
fa(a){var s,r,q,p=new A.aS("receiver","interceptor"),o=Object.getOwnPropertyNames(p)
o.$flags=1
s=o
for(o=s.length,r=0;r<o;++r){q=s[r]
if(p[q]===a)return q}throw A.a(A.V("Field name "+a+" not found.",null))},
e6(a){return v.getIsolateTag(a)},
ko(a){var s,r,q,p,o,n=$.hh.$1(a),m=$.e3[n]
if(m!=null){Object.defineProperty(a,v.dispatchPropertyName,{value:m,enumerable:false,writable:true,configurable:true})
return m.i}s=$.ef[n]
if(s!=null)return s
r=v.interceptorsByTag[n]
if(r==null){q=$.he.$2(a,n)
if(q!=null){m=$.e3[q]
if(m!=null){Object.defineProperty(a,v.dispatchPropertyName,{value:m,enumerable:false,writable:true,configurable:true})
return m.i}s=$.ef[q]
if(s!=null)return s
r=v.interceptorsByTag[q]
n=q}}if(r==null)return null
s=r.prototype
p=n[0]
if(p==="!"){m=A.eg(s)
$.e3[n]=m
Object.defineProperty(a,v.dispatchPropertyName,{value:m,enumerable:false,writable:true,configurable:true})
return m.i}if(p==="~"){$.ef[n]=s
return s}if(p==="-"){o=A.eg(s)
Object.defineProperty(Object.getPrototypeOf(a),v.dispatchPropertyName,{value:o,enumerable:false,writable:true,configurable:true})
return o.i}if(p==="+")return A.hl(a,s)
if(p==="*")throw A.a(A.fy(n))
if(v.leafTags[n]===true){o=A.eg(s)
Object.defineProperty(Object.getPrototypeOf(a),v.dispatchPropertyName,{value:o,enumerable:false,writable:true,configurable:true})
return o.i}else return A.hl(a,s)},
hl(a,b){var s=Object.getPrototypeOf(a)
Object.defineProperty(s,v.dispatchPropertyName,{value:J.f5(b,s,null,null),enumerable:false,writable:true,configurable:true})
return b},
eg(a){return J.f5(a,!1,null,!!a.$iE)},
kq(a,b,c){var s=b.prototype
if(v.leafTags[a]===true)return A.eg(s)
else return J.f5(s,c,null,null)},
kj(){if(!0===$.f3)return
$.f3=!0
A.kk()},
kk(){var s,r,q,p,o,n,m,l
$.e3=Object.create(null)
$.ef=Object.create(null)
A.ki()
s=v.interceptorsByTag
r=Object.getOwnPropertyNames(s)
if(typeof window!="undefined"){window
q=function(){}
for(p=0;p<r.length;++p){o=r[p]
n=$.hm.$1(o)
if(n!=null){m=A.kq(o,s[o],n)
if(m!=null){Object.defineProperty(n,v.dispatchPropertyName,{value:m,enumerable:false,writable:true,configurable:true})
q.prototype=n}}}}for(p=0;p<r.length;++p){o=r[p]
if(/^[A-Za-z_]/.test(o)){l=s[o]
s["!"+o]=l
s["~"+o]=l
s["-"+o]=l
s["+"+o]=l
s["*"+o]=l}}},
ki(){var s,r,q,p,o,n,m=B.u()
m=A.aM(B.v,A.aM(B.w,A.aM(B.o,A.aM(B.o,A.aM(B.x,A.aM(B.y,A.aM(B.z(B.n),m)))))))
if(typeof dartNativeDispatchHooksTransformer!="undefined"){s=dartNativeDispatchHooksTransformer
if(typeof s=="function")s=[s]
if(Array.isArray(s))for(r=0;r<s.length;++r){q=s[r]
if(typeof q=="function")m=q(m)||m}}p=m.getTag
o=m.getUnknownTag
n=m.prototypeForTag
$.hh=new A.e8(p)
$.he=new A.e9(o)
$.hm=new A.ea(n)},
aM(a,b){return a(b)||b},
k7(a,b){var s=b.length,r=v.rttc[""+s+";"+a]
if(r==null)return null
if(s===0)return r
if(s===r.length)return r.apply(null,b)
return r(b)},
fj(a,b,c,d,e,f){var s=b?"m":"",r=c?"":"i",q=d?"u":"",p=e?"s":"",o=function(g,h){try{return new RegExp(g,h)}catch(n){return n}}(a,s+r+q+p+f)
if(o instanceof RegExp)return o
throw A.a(A.z("Illegal RegExp pattern ("+String(o)+")",a,null))},
kv(a,b,c){var s=a.indexOf(b,c)
return s>=0},
hn(a){if(/[[\]{}()*+?.\\^$|]/.test(a))return a.replace(/[[\]{}()*+?.\\^$|]/g,"\\$&")
return a},
an:function an(a,b){this.a=a
this.b=b},
cq:function cq(a,b){this.a=a
this.b=b},
aT:function aT(){},
aV:function aV(a,b,c){this.a=a
this.b=b
this.$ti=c},
cm:function cm(a,b,c){var _=this
_.a=a
_.b=b
_.c=0
_.d=null
_.$ti=c},
aU:function aU(){},
aW:function aW(a,b,c){this.a=a
this.b=b
this.$ti=c},
bf:function bf(){},
cW:function cW(a,b,c,d,e,f){var _=this
_.a=a
_.b=b
_.c=c
_.d=d
_.e=e
_.f=f},
bc:function bc(){},
bT:function bT(a,b,c){this.a=a
this.b=b
this.c=c},
ca:function ca(a){this.a=a},
cR:function cR(a){this.a=a},
aX:function aX(a,b){this.a=a
this.b=b},
bs:function bs(a){this.a=a
this.b=null},
af:function af(){},
cA:function cA(){},
cB:function cB(){},
cV:function cV(){},
cU:function cU(){},
aS:function aS(a,b){this.a=a
this.b=b},
c8:function c8(a){this.a=a},
ah:function ah(a){var _=this
_.a=0
_.f=_.e=_.d=_.c=_.b=null
_.r=0
_.$ti=a},
cN:function cN(a,b){this.a=a
this.b=b
this.c=null},
ai:function ai(a,b){this.a=a
this.$ti=b},
bV:function bV(a,b,c){var _=this
_.a=a
_.b=b
_.c=c
_.d=null},
b5:function b5(a,b){this.a=a
this.$ti=b},
b4:function b4(a,b,c){var _=this
_.a=a
_.b=b
_.c=c
_.d=null},
e8:function e8(a){this.a=a},
e9:function e9(a){this.a=a},
ea:function ea(a){this.a=a},
br:function br(){},
cp:function cp(){},
cJ:function cJ(a,b){var _=this
_.a=a
_.b=b
_.e=_.d=_.c=null},
co:function co(a){this.b=a},
d3:function d3(a,b,c){var _=this
_.a=a
_.b=b
_.c=c
_.d=null},
jp(a){return a},
ic(a){return new Int8Array(a)},
id(a){return new Uint8Array(a)},
a0(a,b,c){if(a>>>0!==a||a>=c)throw A.a(A.f1(b,a))},
jk(a,b,c){var s
if(!(a>>>0!==a))s=b>>>0!==b||a>b||b>c
else s=!0
if(s)throw A.a(A.k8(a,b,c))
return b},
ax:function ax(){},
b9:function b9(){},
bW:function bW(){},
ay:function ay(){},
b7:function b7(){},
b8:function b8(){},
bX:function bX(){},
bY:function bY(){},
bZ:function bZ(){},
c_:function c_(){},
c0:function c0(){},
c1:function c1(){},
c2:function c2(){},
ba:function ba(){},
bb:function bb(){},
bn:function bn(){},
bo:function bo(){},
bp:function bp(){},
bq:function bq(){},
ex(a,b){var s=b.c
return s==null?b.c=A.bv(a,"S",[b.x]):s},
ft(a){var s=a.w
if(s===6||s===7)return A.ft(a.x)
return s===11||s===12},
ii(a){return a.as},
bF(a){return A.dI(v.typeUniverse,a,!1)},
ao(a1,a2,a3,a4){var s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,c,b,a,a0=a2.w
switch(a0){case 5:case 1:case 2:case 3:case 4:return a2
case 6:s=a2.x
r=A.ao(a1,s,a3,a4)
if(r===s)return a2
return A.fI(a1,r,!0)
case 7:s=a2.x
r=A.ao(a1,s,a3,a4)
if(r===s)return a2
return A.fH(a1,r,!0)
case 8:q=a2.y
p=A.aK(a1,q,a3,a4)
if(p===q)return a2
return A.bv(a1,a2.x,p)
case 9:o=a2.x
n=A.ao(a1,o,a3,a4)
m=a2.y
l=A.aK(a1,m,a3,a4)
if(n===o&&l===m)return a2
return A.eC(a1,n,l)
case 10:k=a2.x
j=a2.y
i=A.aK(a1,j,a3,a4)
if(i===j)return a2
return A.fJ(a1,k,i)
case 11:h=a2.x
g=A.ao(a1,h,a3,a4)
f=a2.y
e=A.jZ(a1,f,a3,a4)
if(g===h&&e===f)return a2
return A.fG(a1,g,e)
case 12:d=a2.y
a4+=d.length
c=A.aK(a1,d,a3,a4)
o=a2.x
n=A.ao(a1,o,a3,a4)
if(c===d&&n===o)return a2
return A.eD(a1,n,c,!0)
case 13:b=a2.x
if(b<a4)return a2
a=a3[b-a4]
if(a==null)return a2
return a
default:throw A.a(A.bI("Attempted to substitute unexpected RTI kind "+a0))}},
aK(a,b,c,d){var s,r,q,p,o=b.length,n=A.dQ(o)
for(s=!1,r=0;r<o;++r){q=b[r]
p=A.ao(a,q,c,d)
if(p!==q)s=!0
n[r]=p}return s?n:b},
k_(a,b,c,d){var s,r,q,p,o,n,m=b.length,l=A.dQ(m)
for(s=!1,r=0;r<m;r+=3){q=b[r]
p=b[r+1]
o=b[r+2]
n=A.ao(a,o,c,d)
if(n!==o)s=!0
l.splice(r,3,q,p,n)}return s?l:b},
jZ(a,b,c,d){var s,r=b.a,q=A.aK(a,r,c,d),p=b.b,o=A.aK(a,p,c,d),n=b.c,m=A.k_(a,n,c,d)
if(q===r&&o===p&&m===n)return b
s=new A.cj()
s.a=q
s.b=o
s.c=m
return s},
j(a,b){a[v.arrayRti]=b
return a},
hg(a){var s=a.$S
if(s!=null){if(typeof s=="number")return A.ke(s)
return a.$S()}return null},
kl(a,b){var s
if(A.ft(b))if(a instanceof A.af){s=A.hg(a)
if(s!=null)return s}return A.aP(a)},
aP(a){if(a instanceof A.k)return A.a1(a)
if(Array.isArray(a))return A.a_(a)
return A.eS(J.ar(a))},
a_(a){var s=a[v.arrayRti],r=t.b
if(s==null)return r
if(s.constructor!==r.constructor)return r
return s},
a1(a){var s=a.$ti
return s!=null?s:A.eS(a)},
eS(a){var s=a.constructor,r=s.$ccache
if(r!=null)return r
return A.jy(a,s)},
jy(a,b){var s=a instanceof A.af?Object.getPrototypeOf(Object.getPrototypeOf(a)).constructor:b,r=A.iP(v.typeUniverse,s.name)
b.$ccache=r
return r},
ke(a){var s,r=v.types,q=r[a]
if(typeof q=="string"){s=A.dI(v.typeUniverse,q,!1)
r[a]=s
return s}return q},
kd(a){return A.aq(A.a1(a))},
eX(a){var s
if(a instanceof A.br)return A.k9(a.$r,a.aI())
s=a instanceof A.af?A.hg(a):null
if(s!=null)return s
if(t.q.b(a))return J.hM(a).a
if(Array.isArray(a))return A.a_(a)
return A.aP(a)},
aq(a){var s=a.r
return s==null?a.r=new A.dH(a):s},
k9(a,b){var s,r,q=b,p=q.length
if(p===0)return t.e
s=A.bx(v.typeUniverse,A.eX(q[0]),"@<0>")
for(r=1;r<p;++r)s=A.fL(v.typeUniverse,s,A.eX(q[r]))
return A.bx(v.typeUniverse,s,a)},
P(a){return A.aq(A.dI(v.typeUniverse,a,!1))},
jx(a){var s=this
s.b=A.jX(s)
return s.b(a)},
jX(a){var s,r,q,p
if(a===t.K)return A.jI
if(A.as(a))return A.jM
s=a.w
if(s===6)return A.jt
if(s===1)return A.h4
if(s===7)return A.jD
r=A.jW(a)
if(r!=null)return r
if(s===8){q=a.x
if(a.y.every(A.as)){a.f="$i"+q
if(q==="f")return A.jG
if(a===t.m)return A.jF
return A.jL}}else if(s===10){p=A.k7(a.x,a.y)
return p==null?A.h4:p}return A.jr},
jW(a){if(a.w===8){if(a===t.S)return A.h2
if(a===t.i||a===t.H)return A.jH
if(a===t.N)return A.jK
if(a===t.y)return A.eT}return null},
jw(a){var s=this,r=A.jq
if(A.as(s))r=A.jg
else if(s===t.K)r=A.jf
else if(A.aQ(s)){r=A.js
if(s===t.D)r=A.eN
else if(s===t.u)r=A.fX
else if(s===t.x)r=A.ja
else if(s===t.E)r=A.je
else if(s===t.I)r=A.jc
else if(s===t.B)r=A.fW}else if(s===t.S)r=A.eM
else if(s===t.N)r=A.eO
else if(s===t.y)r=A.j9
else if(s===t.H)r=A.jd
else if(s===t.i)r=A.jb
else if(s===t.m)r=A.fV
s.a=r
return s.a(a)},
jr(a){var s=this
if(a==null)return A.aQ(s)
return A.kn(v.typeUniverse,A.kl(a,s),s)},
jt(a){if(a==null)return!0
return this.x.b(a)},
jL(a){var s,r=this
if(a==null)return A.aQ(r)
s=r.f
if(a instanceof A.k)return!!a[s]
return!!J.ar(a)[s]},
jG(a){var s,r=this
if(a==null)return A.aQ(r)
if(typeof a!="object")return!1
if(Array.isArray(a))return!0
s=r.f
if(a instanceof A.k)return!!a[s]
return!!J.ar(a)[s]},
jF(a){var s=this
if(a==null)return!1
if(typeof a=="object"){if(a instanceof A.k)return!!a[s.f]
return!0}if(typeof a=="function")return!0
return!1},
h3(a){if(typeof a=="object"){if(a instanceof A.k)return t.m.b(a)
return!0}if(typeof a=="function")return!0
return!1},
jq(a){var s=this
if(a==null){if(A.aQ(s))return a}else if(s.b(a))return a
throw A.w(A.h_(a,s),new Error())},
js(a){var s=this
if(a==null||s.b(a))return a
throw A.w(A.h_(a,s),new Error())},
h_(a,b){return new A.bt("TypeError: "+A.fC(a,A.G(b,null)))},
fC(a,b){return A.cE(a)+": type '"+A.G(A.eX(a),null)+"' is not a subtype of type '"+b+"'"},
H(a,b){return new A.bt("TypeError: "+A.fC(a,b))},
jD(a){var s=this
return s.x.b(a)||A.ex(v.typeUniverse,s).b(a)},
jI(a){return a!=null},
jf(a){if(a!=null)return a
throw A.w(A.H(a,"Object"),new Error())},
jM(a){return!0},
jg(a){return a},
h4(a){return!1},
eT(a){return!0===a||!1===a},
j9(a){if(!0===a)return!0
if(!1===a)return!1
throw A.w(A.H(a,"bool"),new Error())},
ja(a){if(!0===a)return!0
if(!1===a)return!1
if(a==null)return a
throw A.w(A.H(a,"bool?"),new Error())},
jb(a){if(typeof a=="number")return a
throw A.w(A.H(a,"double"),new Error())},
jc(a){if(typeof a=="number")return a
if(a==null)return a
throw A.w(A.H(a,"double?"),new Error())},
h2(a){return typeof a=="number"&&Math.floor(a)===a},
eM(a){if(typeof a=="number"&&Math.floor(a)===a)return a
throw A.w(A.H(a,"int"),new Error())},
eN(a){if(typeof a=="number"&&Math.floor(a)===a)return a
if(a==null)return a
throw A.w(A.H(a,"int?"),new Error())},
jH(a){return typeof a=="number"},
jd(a){if(typeof a=="number")return a
throw A.w(A.H(a,"num"),new Error())},
je(a){if(typeof a=="number")return a
if(a==null)return a
throw A.w(A.H(a,"num?"),new Error())},
jK(a){return typeof a=="string"},
eO(a){if(typeof a=="string")return a
throw A.w(A.H(a,"String"),new Error())},
fX(a){if(typeof a=="string")return a
if(a==null)return a
throw A.w(A.H(a,"String?"),new Error())},
fV(a){if(A.h3(a))return a
throw A.w(A.H(a,"JSObject"),new Error())},
fW(a){if(a==null)return a
if(A.h3(a))return a
throw A.w(A.H(a,"JSObject?"),new Error())},
h8(a,b){var s,r,q
for(s="",r="",q=0;q<a.length;++q,r=", ")s+=r+A.G(a[q],b)
return s},
jR(a,b){var s,r,q,p,o,n,m=a.x,l=a.y
if(""===m)return"("+A.h8(l,b)+")"
s=l.length
r=m.split(",")
q=r.length-s
for(p="(",o="",n=0;n<s;++n,o=", "){p+=o
if(q===0)p+="{"
p+=A.G(l[n],b)
if(q>=0)p+=" "+r[q];++q}return p+"})"},
h0(a1,a2,a3){var s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,c,b,a=", ",a0=null
if(a3!=null){s=a3.length
if(a2==null)a2=A.j([],t.s)
else a0=a2.length
r=a2.length
for(q=s;q>0;--q)a2.push("T"+(r+q))
for(p=t.X,o="<",n="",q=0;q<s;++q,n=a){o=o+n+a2[a2.length-1-q]
m=a3[q]
l=m.w
if(!(l===2||l===3||l===4||l===5||m===p))o+=" extends "+A.G(m,a2)}o+=">"}else o=""
p=a1.x
k=a1.y
j=k.a
i=j.length
h=k.b
g=h.length
f=k.c
e=f.length
d=A.G(p,a2)
for(c="",b="",q=0;q<i;++q,b=a)c+=b+A.G(j[q],a2)
if(g>0){c+=b+"["
for(b="",q=0;q<g;++q,b=a)c+=b+A.G(h[q],a2)
c+="]"}if(e>0){c+=b+"{"
for(b="",q=0;q<e;q+=3,b=a){c+=b
if(f[q+1])c+="required "
c+=A.G(f[q+2],a2)+" "+f[q]}c+="}"}if(a0!=null){a2.toString
a2.length=a0}return o+"("+c+") => "+d},
G(a,b){var s,r,q,p,o,n,m=a.w
if(m===5)return"erased"
if(m===2)return"dynamic"
if(m===3)return"void"
if(m===1)return"Never"
if(m===4)return"any"
if(m===6){s=a.x
r=A.G(s,b)
q=s.w
return(q===11||q===12?"("+r+")":r)+"?"}if(m===7)return"FutureOr<"+A.G(a.x,b)+">"
if(m===8){p=A.k0(a.x)
o=a.y
return o.length>0?p+("<"+A.h8(o,b)+">"):p}if(m===10)return A.jR(a,b)
if(m===11)return A.h0(a,b,null)
if(m===12)return A.h0(a.x,b,a.y)
if(m===13){n=a.x
return b[b.length-1-n]}return"?"},
k0(a){var s=A.ho(a)
if(s!=null)return s
return"minified:"+a},
iQ(a,b){var s=a.tR[b]
while(typeof s=="string")s=a.tR[s]
return s},
iP(a,b){var s,r,q,p,o,n=a.eT,m=n[b]
if(m==null)return A.dI(a,b,!1)
else if(typeof m=="number"){s=m
r=A.bw(a,5,"#")
q=A.dQ(s)
for(p=0;p<s;++p)q[p]=r
o=A.bv(a,b,q)
n[b]=o
return o}else return m},
iO(a,b){return A.fT(a.tR,b)},
iN(a,b){return A.fT(a.eT,b)},
dI(a,b,c){var s,r=a.eC,q=r.get(b)
if(q!=null)return q
s=A.fK(a,null,b,!1)
r.set(b,s)
return s},
bx(a,b,c){var s,r,q=b.z
if(q==null)q=b.z=new Map()
s=q.get(c)
if(s!=null)return s
r=A.fK(a,b,c,!0)
q.set(c,r)
return r},
fL(a,b,c){var s,r,q,p=b.Q
if(p==null)p=b.Q=new Map()
s=c.as
r=p.get(s)
if(r!=null)return r
q=A.eC(a,b,c.w===9?c.y:[c])
p.set(s,q)
return q},
fK(a,b,c,d){return A.iF(A.iz(a,b,c,d))},
ab(a,b){b.a=A.jw
b.b=A.jx
return b},
bw(a,b,c){var s,r,q=a.eC.get(c)
if(q!=null)return q
s=new A.M(null,null)
s.w=b
s.as=c
r=A.ab(a,s)
a.eC.set(c,r)
return r},
fI(a,b,c){var s,r=b.as+"?",q=a.eC.get(r)
if(q!=null)return q
s=A.iL(a,b,r,c)
a.eC.set(r,s)
return s},
iL(a,b,c,d){var s,r,q
if(d){s=b.w
r=!0
if(!A.as(b))if(!(b===t.P||b===t.T))if(s!==6)r=s===7&&A.aQ(b.x)
if(r)return b
else if(s===1)return t.P}q=new A.M(null,null)
q.w=6
q.x=b
q.as=c
return A.ab(a,q)},
fH(a,b,c){var s,r=b.as+"/",q=a.eC.get(r)
if(q!=null)return q
s=A.iJ(a,b,r,c)
a.eC.set(r,s)
return s},
iJ(a,b,c,d){var s,r
if(d){s=b.w
if(A.as(b)||b===t.K)return b
else if(s===1)return A.bv(a,"S",[b])
else if(b===t.P||b===t.T)return t.Y}r=new A.M(null,null)
r.w=7
r.x=b
r.as=c
return A.ab(a,r)},
iM(a,b){var s,r,q=""+b+"^",p=a.eC.get(q)
if(p!=null)return p
s=new A.M(null,null)
s.w=13
s.x=b
s.as=q
r=A.ab(a,s)
a.eC.set(q,r)
return r},
bu(a){var s,r,q,p=a.length
for(s="",r="",q=0;q<p;++q,r=",")s+=r+a[q].as
return s},
iI(a){var s,r,q,p,o,n=a.length
for(s="",r="",q=0;q<n;q+=3,r=","){p=a[q]
o=a[q+1]?"!":":"
s+=r+p+o+a[q+2].as}return s},
bv(a,b,c){var s,r,q,p=b
if(c.length>0)p+="<"+A.bu(c)+">"
s=a.eC.get(p)
if(s!=null)return s
r=new A.M(null,null)
r.w=8
r.x=b
r.y=c
if(c.length>0)r.c=c[0]
r.as=p
q=A.ab(a,r)
a.eC.set(p,q)
return q},
eC(a,b,c){var s,r,q,p,o,n
if(b.w===9){s=b.x
r=b.y.concat(c)}else{r=c
s=b}q=s.as+(";<"+A.bu(r)+">")
p=a.eC.get(q)
if(p!=null)return p
o=new A.M(null,null)
o.w=9
o.x=s
o.y=r
o.as=q
n=A.ab(a,o)
a.eC.set(q,n)
return n},
fJ(a,b,c){var s,r,q="+"+(b+"("+A.bu(c)+")"),p=a.eC.get(q)
if(p!=null)return p
s=new A.M(null,null)
s.w=10
s.x=b
s.y=c
s.as=q
r=A.ab(a,s)
a.eC.set(q,r)
return r},
fG(a,b,c){var s,r,q,p,o,n=b.as,m=c.a,l=m.length,k=c.b,j=k.length,i=c.c,h=i.length,g="("+A.bu(m)
if(j>0){s=l>0?",":""
g+=s+"["+A.bu(k)+"]"}if(h>0){s=l>0?",":""
g+=s+"{"+A.iI(i)+"}"}r=n+(g+")")
q=a.eC.get(r)
if(q!=null)return q
p=new A.M(null,null)
p.w=11
p.x=b
p.y=c
p.as=r
o=A.ab(a,p)
a.eC.set(r,o)
return o},
eD(a,b,c,d){var s,r=b.as+("<"+A.bu(c)+">"),q=a.eC.get(r)
if(q!=null)return q
s=A.iK(a,b,c,r,d)
a.eC.set(r,s)
return s},
iK(a,b,c,d,e){var s,r,q,p,o,n,m,l
if(e){s=c.length
r=A.dQ(s)
for(q=0,p=0;p<s;++p){o=c[p]
if(o.w===1){r[p]=o;++q}}if(q>0){n=A.ao(a,b,r,0)
m=A.aK(a,c,r,0)
return A.eD(a,n,m,c!==m)}}l=new A.M(null,null)
l.w=12
l.x=b
l.y=c
l.as=d
return A.ab(a,l)},
iz(a,b,c,d){return{u:a,e:b,r:c,s:[],p:0,n:d}},
iF(a){var s,r,q,p,o,n,m,l=a.r,k=a.s
for(s=l.length,r=0;r<s;){q=l.charCodeAt(r)
if(q>=48&&q<=57)r=A.iB(r+1,q,l,k)
else if((((q|32)>>>0)-97&65535)<26||q===95||q===36||q===124)r=A.fE(a,r,l,k,!1)
else if(q===46)r=A.fE(a,r,l,k,!0)
else{++r
switch(q){case 44:break
case 58:k.push(!1)
break
case 33:k.push(!0)
break
case 59:k.push(A.am(a.u,a.e,k.pop()))
break
case 94:k.push(A.iM(a.u,k.pop()))
break
case 35:k.push(A.bw(a.u,5,"#"))
break
case 64:k.push(A.bw(a.u,2,"@"))
break
case 126:k.push(A.bw(a.u,3,"~"))
break
case 60:k.push(a.p)
a.p=k.length
break
case 62:A.iD(a,k)
break
case 38:A.iC(a,k)
break
case 63:p=a.u
k.push(A.fI(p,A.am(p,a.e,k.pop()),a.n))
break
case 47:p=a.u
k.push(A.fH(p,A.am(p,a.e,k.pop()),a.n))
break
case 40:k.push(-3)
k.push(a.p)
a.p=k.length
break
case 41:A.iA(a,k)
break
case 91:k.push(a.p)
a.p=k.length
break
case 93:o=k.splice(a.p)
A.fF(a.u,a.e,o)
a.p=k.pop()
k.push(o)
k.push(-1)
break
case 123:k.push(a.p)
a.p=k.length
break
case 125:o=k.splice(a.p)
A.iG(a.u,a.e,o)
a.p=k.pop()
k.push(o)
k.push(-2)
break
case 43:n=l.indexOf("(",r)
k.push(l.substring(r,n))
k.push(-4)
k.push(a.p)
a.p=k.length
r=n+1
break
default:throw"Bad character "+q}}}m=k.pop()
return A.am(a.u,a.e,m)},
iB(a,b,c,d){var s,r,q=b-48
for(s=c.length;a<s;++a){r=c.charCodeAt(a)
if(!(r>=48&&r<=57))break
q=q*10+(r-48)}d.push(q)
return a},
fE(a,b,c,d,e){var s,r,q,p,o,n,m=b+1
for(s=c.length;m<s;++m){r=c.charCodeAt(m)
if(r===46){if(e)break
e=!0}else{if(!((((r|32)>>>0)-97&65535)<26||r===95||r===36||r===124))q=r>=48&&r<=57
else q=!0
if(!q)break}}p=c.substring(b,m)
if(e){s=a.u
o=a.e
if(o.w===9)o=o.x
n=A.iQ(s,o.x)[p]
if(n==null)A.at('No "'+p+'" in "'+A.ii(o)+'"')
d.push(A.bx(s,o,n))}else d.push(p)
return m},
iD(a,b){var s,r=a.u,q=A.fD(a,b),p=b.pop()
if(typeof p=="string")b.push(A.bv(r,p,q))
else{s=A.am(r,a.e,p)
switch(s.w){case 11:b.push(A.eD(r,s,q,a.n))
break
default:b.push(A.eC(r,s,q))
break}}},
iA(a,b){var s,r,q,p=a.u,o=b.pop(),n=null,m=null
if(typeof o=="number")switch(o){case-1:n=b.pop()
break
case-2:m=b.pop()
break
default:b.push(o)
break}else b.push(o)
s=A.fD(a,b)
o=b.pop()
switch(o){case-3:o=b.pop()
if(n==null)n=p.sEA
if(m==null)m=p.sEA
r=A.am(p,a.e,o)
q=new A.cj()
q.a=s
q.b=n
q.c=m
b.push(A.fG(p,r,q))
return
case-4:b.push(A.fJ(p,b.pop(),s))
return
default:throw A.a(A.bI("Unexpected state under `()`: "+A.l(o)))}},
iC(a,b){var s=b.pop()
if(0===s){b.push(A.bw(a.u,1,"0&"))
return}if(1===s){b.push(A.bw(a.u,4,"1&"))
return}throw A.a(A.bI("Unexpected extended operation "+A.l(s)))},
fD(a,b){var s=b.splice(a.p)
A.fF(a.u,a.e,s)
a.p=b.pop()
return s},
am(a,b,c){if(typeof c=="string")return A.bv(a,c,a.sEA)
else if(typeof c=="number"){b.toString
return A.iE(a,b,c)}else return c},
fF(a,b,c){var s,r=c.length
for(s=0;s<r;++s)c[s]=A.am(a,b,c[s])},
iG(a,b,c){var s,r=c.length
for(s=2;s<r;s+=3)c[s]=A.am(a,b,c[s])},
iE(a,b,c){var s,r,q=b.w
if(q===9){if(c===0)return b.x
s=b.y
r=s.length
if(c<=r)return s[c-1]
c-=r
b=b.x
q=b.w}else if(c===0)return b
if(q!==8)throw A.a(A.bI("Indexed base must be an interface type"))
s=b.y
if(c<=s.length)return s[c-1]
throw A.a(A.bI("Bad index "+c+" for "+b.h(0)))},
kn(a,b,c){var s,r=b.d
if(r==null)r=b.d=new Map()
s=r.get(c)
if(s==null){s=A.v(a,b,null,c,null)
r.set(c,s)}return s},
v(a,b,c,d,e){var s,r,q,p,o,n,m,l,k,j,i
if(b===d)return!0
if(A.as(d))return!0
s=b.w
if(s===4)return!0
if(A.as(b))return!1
if(b.w===1)return!0
r=s===13
if(r)if(A.v(a,c[b.x],c,d,e))return!0
q=d.w
p=t.P
if(b===p||b===t.T){if(q===7)return A.v(a,b,c,d.x,e)
return d===p||d===t.T||q===6}if(d===t.K){if(s===7)return A.v(a,b.x,c,d,e)
return s!==6}if(s===7){if(!A.v(a,b.x,c,d,e))return!1
return A.v(a,A.ex(a,b),c,d,e)}if(s===6)return A.v(a,p,c,d,e)&&A.v(a,b.x,c,d,e)
if(q===7){if(A.v(a,b,c,d.x,e))return!0
return A.v(a,b,c,A.ex(a,d),e)}if(q===6)return A.v(a,b,c,p,e)||A.v(a,b,c,d.x,e)
if(r)return!1
p=s!==11
if((!p||s===12)&&d===t.Z)return!0
o=s===10
if(o&&d===t.L)return!0
if(q===12){if(b===t.g)return!0
if(s!==12)return!1
n=b.y
m=d.y
l=n.length
if(l!==m.length)return!1
c=c==null?n:n.concat(c)
e=e==null?m:m.concat(e)
for(k=0;k<l;++k){j=n[k]
i=m[k]
if(!A.v(a,j,c,i,e)||!A.v(a,i,e,j,c))return!1}return A.h1(a,b.x,c,d.x,e)}if(q===11){if(b===t.g)return!0
if(p)return!1
return A.h1(a,b,c,d,e)}if(s===8){if(q!==8)return!1
return A.jE(a,b,c,d,e)}if(o&&q===10)return A.jJ(a,b,c,d,e)
return!1},
h1(a3,a4,a5,a6,a7){var s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,c,b,a,a0,a1,a2
if(!A.v(a3,a4.x,a5,a6.x,a7))return!1
s=a4.y
r=a6.y
q=s.a
p=r.a
o=q.length
n=p.length
if(o>n)return!1
m=n-o
l=s.b
k=r.b
j=l.length
i=k.length
if(o+j<n+i)return!1
for(h=0;h<o;++h){g=q[h]
if(!A.v(a3,p[h],a7,g,a5))return!1}for(h=0;h<m;++h){g=l[h]
if(!A.v(a3,p[o+h],a7,g,a5))return!1}for(h=0;h<i;++h){g=l[m+h]
if(!A.v(a3,k[h],a7,g,a5))return!1}f=s.c
e=r.c
d=f.length
c=e.length
for(b=0,a=0;a<c;a+=3){a0=e[a]
for(;;){if(b>=d)return!1
a1=f[b]
b+=3
if(a0<a1)return!1
a2=f[b-2]
if(a1<a0){if(a2)return!1
continue}g=e[a+1]
if(a2&&!g)return!1
g=f[b-1]
if(!A.v(a3,e[a+2],a7,g,a5))return!1
break}}while(b<d){if(f[b+1])return!1
b+=3}return!0},
jE(a,b,c,d,e){var s,r,q,p,o,n=b.x,m=d.x
while(n!==m){s=a.tR[n]
if(s==null)return!1
if(typeof s=="string"){n=s
continue}r=s[m]
if(r==null)return!1
q=r.length
p=q>0?new Array(q):v.typeUniverse.sEA
for(o=0;o<q;++o)p[o]=A.bx(a,b,r[o])
return A.fU(a,p,null,c,d.y,e)}return A.fU(a,b.y,null,c,d.y,e)},
fU(a,b,c,d,e,f){var s,r=b.length
for(s=0;s<r;++s)if(!A.v(a,b[s],d,e[s],f))return!1
return!0},
jJ(a,b,c,d,e){var s,r=b.y,q=d.y,p=r.length
if(p!==q.length)return!1
if(b.x!==d.x)return!1
for(s=0;s<p;++s)if(!A.v(a,r[s],c,q[s],e))return!1
return!0},
aQ(a){var s=a.w,r=!0
if(!(a===t.P||a===t.T))if(!A.as(a))if(s!==6)r=s===7&&A.aQ(a.x)
return r},
as(a){var s=a.w
return s===2||s===3||s===4||s===5||a===t.X},
fT(a,b){var s,r,q=Object.keys(b),p=q.length
for(s=0;s<p;++s){r=q[s]
a[r]=b[r]}},
dQ(a){return a>0?new Array(a):v.typeUniverse.sEA},
M:function M(a,b){var _=this
_.a=a
_.b=b
_.r=_.f=_.d=_.c=null
_.w=0
_.as=_.Q=_.z=_.y=_.x=null},
cj:function cj(){this.c=this.b=this.a=null},
dH:function dH(a){this.a=a},
ci:function ci(){},
bt:function bt(a){this.a=a},
iu(){var s,r,q
if(self.scheduleImmediate!=null)return A.k3()
if(self.MutationObserver!=null&&self.document!=null){s={}
r=self.document.createElement("div")
q=self.document.createElement("span")
s.a=null
new self.MutationObserver(A.aN(new A.d5(s),1)).observe(r,{childList:true})
return new A.d4(s,r,q)}else if(self.setImmediate!=null)return A.k4()
return A.k5()},
iv(a){self.scheduleImmediate(A.aN(new A.d6(a),0))},
iw(a){self.setImmediate(A.aN(new A.d7(a),0))},
ix(a){A.eA(B.D,a)},
eA(a,b){return A.iH(a.a/1000|0,b)},
iH(a,b){var s=new A.dF()
s.bl(a,b)
return s},
eV(a){return new A.ce(new A.x($.q,a.j("x<0>")),a.j("ce<0>"))},
eR(a,b){a.$2(0,null)
b.b=!0
return b.a},
dT(a,b){A.jh(a,b)},
eQ(a,b){b.am(a)},
eP(a,b){b.an(A.au(a),A.aO(a))},
jh(a,b){var s,r,q=new A.dU(b),p=new A.dV(b)
if(a instanceof A.x)a.aP(q,p,t.z)
else{s=t.z
if(a instanceof A.x)a.aA(q,p,s)
else{r=new A.x($.q,t.w)
r.a=8
r.c=a
r.aP(q,p,s)}}},
eZ(a){var s=function(b,c){return function(d,e){while(true){try{b(d,e)
break}catch(r){e=r
d=c}}}}(a,1)
return $.q.b9(new A.e2(s))},
em(a){var s
if(t.C.b(a)){s=a.gP()
if(s!=null)return s}return B.h},
jz(a,b){if($.q===B.d)return null
return null},
jA(a,b){if($.q!==B.d)A.jz(a,b)
if(b==null)if(t.C.b(a)){b=a.gP()
if(b==null){A.fq(a,B.h)
b=B.h}}else b=B.h
else if(t.C.b(a))A.fq(a,b)
return new A.J(a,b)},
eB(a,b,c){var s,r,q,p={},o=p.a=a
while(s=o.a,(s&4)!==0){o=o.c
p.a=o}if(o===b){s=A.ij()
b.a9(new A.J(new A.I(!0,o,null,"Cannot complete a future with itself"),s))
return}r=b.a&1
s=o.a=s|r
if((s&24)===0){q=b.c
b.a=b.a&1|4
b.c=o
o.aL(q)
return}if(!c)if(b.c==null)o=(s&16)===0||r!==0
else o=!1
else o=!0
if(o){q=b.Z()
b.X(p.a)
A.aE(b,q)
return}b.a^=2
A.cx(null,null,b.b,new A.dd(p,b))},
aE(a,b){var s,r,q,p,o,n,m,l,k,j,i,h,g={},f=g.a=a
for(;;){s={}
r=f.a
q=(r&16)===0
p=!q
if(b==null){if(p&&(r&1)===0){f=f.c
A.eW(f.a,f.b)}return}s.a=b
o=b.a
for(f=b;o!=null;f=o,o=n){f.a=null
A.aE(g.a,f)
s.a=o
n=o.a}r=g.a
m=r.c
s.b=p
s.c=m
if(q){l=f.c
l=(l&1)!==0||(l&15)===8}else l=!0
if(l){k=f.b.b
if(p){r=r.b===k
r=!(r||r)}else r=!1
if(r){A.eW(m.a,m.b)
return}j=$.q
if(j!==k)$.q=k
else j=null
f=f.c
if((f&15)===8)new A.dh(s,g,p).$0()
else if(q){if((f&1)!==0)new A.dg(s,m).$0()}else if((f&2)!==0)new A.df(g,s).$0()
if(j!=null)$.q=j
f=s.c
if(f instanceof A.x){r=s.a.$ti
r=r.j("S<2>").b(f)||!r.y[1].b(f)}else r=!1
if(r){i=s.a.b
if((f.a&24)!==0){h=i.c
i.c=null
b=i.a_(h)
i.a=f.a&30|i.a&1
i.c=f.c
g.a=f
continue}else A.eB(f,i,!0)
return}}i=s.a.b
h=i.c
i.c=null
b=i.a_(h)
f=s.b
r=s.c
if(!f){i.a=8
i.c=r}else{i.a=i.a&1|16
i.c=r}g.a=i
f=i}},
jS(a,b){if(t.Q.b(a))return b.b9(a)
if(t.v.b(a))return a
throw A.a(A.f8(a,"onError",u.c))},
jP(){var s,r
for(s=$.aJ;s!=null;s=$.aJ){$.bE=null
r=s.b
$.aJ=r
if(r==null)$.bD=null
s.a.$0()}},
jY(){$.eU=!0
try{A.jP()}finally{$.bE=null
$.eU=!1
if($.aJ!=null)$.f6().$1(A.hf())}},
ha(a){var s=new A.cf(a),r=$.bD
if(r==null){$.aJ=$.bD=s
if(!$.eU)$.f6().$1(A.hf())}else $.bD=r.b=s},
jV(a){var s,r,q,p=$.aJ
if(p==null){A.ha(a)
$.bE=$.bD
return}s=new A.cf(a)
r=$.bE
if(r==null){s.b=p
$.aJ=$.bE=s}else{q=r.b
s.b=q
$.bE=r.b=s
if(q==null)$.bD=s}},
kF(a){A.f_(a,"stream",t.K)
return new A.cs()},
fw(a,b){var s=$.q
if(s===B.d)return A.eA(a,b)
return A.eA(a,s.aR(b))},
eW(a,b){A.jV(new A.e0(a,b))},
h7(a,b,c,d){var s,r=$.q
if(r===c)return d.$0()
$.q=c
s=r
try{r=d.$0()
return r}finally{$.q=s}},
jU(a,b,c,d,e){var s,r=$.q
if(r===c)return d.$1(e)
$.q=c
s=r
try{r=d.$1(e)
return r}finally{$.q=s}},
jT(a,b,c,d,e,f){var s,r=$.q
if(r===c)return d.$2(e,f)
$.q=c
s=r
try{r=d.$2(e,f)
return r}finally{$.q=s}},
cx(a,b,c,d){if(B.d!==c){d=c.aR(d)
d=d}A.ha(d)},
d5:function d5(a){this.a=a},
d4:function d4(a,b,c){this.a=a
this.b=b
this.c=c},
d6:function d6(a){this.a=a},
d7:function d7(a){this.a=a},
dF:function dF(){this.b=null},
dG:function dG(a,b){this.a=a
this.b=b},
ce:function ce(a,b){this.a=a
this.b=!1
this.$ti=b},
dU:function dU(a){this.a=a},
dV:function dV(a){this.a=a},
e2:function e2(a){this.a=a},
J:function J(a,b){this.a=a
this.b=b},
cg:function cg(){},
bk:function bk(a,b){this.a=a
this.$ti=b},
aD:function aD(a,b,c,d,e){var _=this
_.a=null
_.b=a
_.c=b
_.d=c
_.e=d
_.$ti=e},
x:function x(a,b){var _=this
_.a=0
_.b=a
_.c=null
_.$ti=b},
da:function da(a,b){this.a=a
this.b=b},
de:function de(a,b){this.a=a
this.b=b},
dd:function dd(a,b){this.a=a
this.b=b},
dc:function dc(a,b){this.a=a
this.b=b},
db:function db(a,b){this.a=a
this.b=b},
dh:function dh(a,b,c){this.a=a
this.b=b
this.c=c},
di:function di(a,b){this.a=a
this.b=b},
dj:function dj(a){this.a=a},
dg:function dg(a,b){this.a=a
this.b=b},
df:function df(a,b){this.a=a
this.b=b},
cf:function cf(a){this.a=a
this.b=null},
cs:function cs(){},
dR:function dR(){},
dy:function dy(){},
dz:function dz(a,b){this.a=a
this.b=b},
e0:function e0(a,b){this.a=a
this.b=b},
fl(a,b,c){return A.ka(a,new A.ah(b.j("@<0>").D(c).j("ah<1,2>")))},
eu(a,b){return new A.ah(a.j("@<0>").D(b).j("ah<1,2>"))},
eq(a){var s,r=A.a_(a),q=new J.Q(a,a.length,r.j("Q<1>"))
if(q.m()){s=q.d
return s==null?r.c.a(s):s}return null},
ev(a){var s,r
if(A.f4(a))return"{...}"
s=new A.B("")
try{r={}
$.ap.push(a)
s.a+="{"
r.a=!0
a.I(0,new A.cP(r,s))
s.a+="}"}finally{$.ap.pop()}r=s.a
return r.charCodeAt(0)==0?r:r},
e:function e(){},
X:function X(){},
cP:function cP(a,b){this.a=a
this.b=b},
cu:function cu(){},
b6:function b6(){},
aC:function aC(a,b){this.a=a
this.$ti=b},
aA:function aA(){},
by:function by(){},
jQ(a,b){var s,r,q,p=null
try{p=JSON.parse(a)}catch(r){s=A.au(r)
q=A.z(String(s),null,null)
throw A.a(q)}q=A.dW(p)
return q},
dW(a){var s
if(a==null)return null
if(typeof a!="object")return a
if(!Array.isArray(a))return new A.ck(a,Object.create(null))
for(s=0;s<a.length;++s)a[s]=A.dW(a[s])
return a},
j6(a,b,c){var s,r,q,p,o=c-b
if(o<=4096)s=$.hG()
else s=new Uint8Array(o)
for(r=J.e4(a),q=0;q<o;++q){p=r.k(a,b+q)
if((p&255)!==p)p=255
s[q]=p}return s},
j5(a,b,c,d){var s=a?$.hF():$.hE()
if(s==null)return null
if(0===c&&d===b.length)return A.fS(s,b)
return A.fS(s,b.subarray(c,d))},
fS(a,b){var s,r
try{s=a.decode(b)
return s}catch(r){}return null},
f9(a,b,c,d,e,f){if(B.b.a6(f,4)!==0)throw A.a(A.z("Invalid base64 padding, padded length must be multiple of four, is "+f,a,c))
if(d+e!==f)throw A.a(A.z("Invalid base64 padding, '=' not at the end",a,b))
if(e>2)throw A.a(A.z("Invalid base64 padding, more than two '=' characters",a,b))},
j7(a){switch(a){case 65:return"Missing extension byte"
case 67:return"Unexpected extension byte"
case 69:return"Invalid UTF-8 byte"
case 71:return"Overlong encoding"
case 73:return"Out of unicode range"
case 75:return"Encoded surrogate"
case 77:return"Unfinished UTF-8 octet sequence"
default:return""}},
ck:function ck(a,b){this.a=a
this.b=b
this.c=null},
cl:function cl(a){this.a=a},
dO:function dO(){},
dN:function dN(){},
cy:function cy(){},
cz:function cz(){},
bL:function bL(){},
bN:function bN(){},
cD:function cD(){},
cL:function cL(){},
cM:function cM(a){this.a=a},
d0:function d0(){},
d2:function d2(){},
dP:function dP(a){this.b=0
this.c=a},
d1:function d1(a){this.a=a},
dM:function dM(a){this.a=a
this.b=16
this.c=0},
km(a){var s=A.fo(a,null)
if(s!=null)return s
throw A.a(A.z(a,null,null))},
hX(a,b){a=A.w(a,new Error())
a.stack=b.h(0)
throw a},
fm(a,b,c,d){var s,r=J.i6(a,d)
if(a!==0&&b!=null)for(s=0;s<a;++s)r[s]=b
return r},
ib(a,b,c){var s,r,q=A.j([],c.j("n<0>"))
for(s=a.length,r=0;r<a.length;a.length===s||(0,A.N)(a),++r)q.push(a[r])
q.$flags=1
return q},
cO(a,b){var s,r=A.j([],b.j("n<0>"))
for(s=J.aR(a);s.m();)r.push(s.gp())
return r},
fv(a,b,c){var s,r
A.ew(b,"start")
if(c!=null){s=c-b
if(s<0)throw A.a(A.F(c,b,null,"end",null))
if(s===0)return""}r=A.ik(a,b,c)
return r},
ik(a,b,c){var s=a.length
if(b>=s)return""
return A.ih(a,b,c==null||c>s?s:c)},
fs(a,b){return new A.cJ(a,A.fj(a,!1,b,!1,!1,""))},
fu(a,b,c){var s=J.aR(b)
if(!s.m())return a
if(c.length===0){do a+=A.l(s.gp())
while(s.m())}else{a+=A.l(s.gp())
while(s.m())a=a+c+A.l(s.gp())}return a},
eJ(a,b,c,d){var s,r,q,p,o,n="0123456789ABCDEF"
if(c===B.e){s=$.hC()
s=s.b.test(b)}else s=!1
if(s)return b
r=B.C.ao(b)
for(s=r.length,q=0,p="";q<s;++q){o=r[q]
if(o<128&&(u.f.charCodeAt(o)&a)!==0)p+=A.a7(o)
else p=d&&o===32?p+"+":p+"%"+n[o>>>4&15]+n[o&15]}return p.charCodeAt(0)==0?p:p},
iY(a){var s,r,q
if(!$.hD())return A.iZ(a)
s=new URLSearchParams()
a.I(0,new A.dL(s))
r=s.toString()
q=r.length
if(q>0&&r[q-1]==="=")r=B.a.i(r,0,q-1)
return r.replace(/=&|\*|%7E/g,b=>b==="=&"?"&":b==="*"?"%2A":"~")},
ij(){return A.aO(new Error())},
cE(a){if(typeof a=="number"||A.eT(a)||a==null)return J.U(a)
if(typeof a=="string")return JSON.stringify(a)
return A.fp(a)},
hY(a,b){A.f_(a,"error",t.K)
A.f_(b,"stackTrace",t.k)
A.hX(a,b)},
bI(a){return new A.bH(a)},
V(a,b){return new A.I(!1,null,b,a)},
f8(a,b,c){return new A.I(!0,a,b,c)},
F(a,b,c,d,e){return new A.bd(b,c,!0,a,d,"Invalid value")},
be(a,b,c){if(0>a||a>c)throw A.a(A.F(a,0,c,"start",null))
if(b!=null){if(a>b||b>c)throw A.a(A.F(b,a,c,"end",null))
return b}return c},
ew(a,b){if(a<0)throw A.a(A.F(a,0,null,b,null))
return a},
ep(a,b,c,d){return new A.bO(b,!0,a,d,"Index out of range")},
bj(a){return new A.bi(a)},
fy(a){return new A.c9(a)},
ey(a){return new A.bh(a)},
ag(a){return new A.bM(a)},
z(a,b,c){return new A.R(a,b,c)},
i4(a,b,c){var s,r
if(A.f4(a)){if(b==="("&&c===")")return"(...)"
return b+"..."+c}s=A.j([],t.s)
$.ap.push(a)
try{A.jN(a,s)}finally{$.ap.pop()}r=A.fu(b,s,", ")+c
return r.charCodeAt(0)==0?r:r},
er(a,b,c){var s,r
if(A.f4(a))return b+"..."+c
s=new A.B(b)
$.ap.push(a)
try{r=s
r.a=A.fu(r.a,a,", ")}finally{$.ap.pop()}s.a+=c
r=s.a
return r.charCodeAt(0)==0?r:r},
jN(a,b){var s,r,q,p,o,n,m,l=a.gB(a),k=0,j=0
for(;;){if(!(k<80||j<3))break
if(!l.m())return
s=A.l(l.gp())
b.push(s)
k+=s.length+2;++j}if(!l.m()){if(j<=5)return
r=b.pop()
q=b.pop()}else{p=l.gp();++j
if(!l.m()){if(j<=4){b.push(A.l(p))
return}r=A.l(p)
q=b.pop()
k+=r.length+2}else{o=l.gp();++j
for(;l.m();p=o,o=n){n=l.gp();++j
if(j>100){for(;;){if(!(k>75&&j>3))break
k-=b.pop().length+2;--j}b.push("...")
return}}q=A.l(p)
r=A.l(o)
k+=r.length+q.length+4}}if(j>b.length+2){k+=5
m="..."}else m=null
for(;;){if(!(k>80&&b.length>3))break
k-=b.pop().length+2
if(m==null){k+=5
m="..."}}if(m!=null)b.push(m)
b.push(q)
b.push(r)},
ie(a,b,c,d){var s
if(B.i===c){s=B.b.gn(a)
b=J.a2(b)
return A.ez(A.a9(A.a9($.el(),s),b))}if(B.i===d){s=B.b.gn(a)
b=J.a2(b)
c=J.a2(c)
return A.ez(A.a9(A.a9(A.a9($.el(),s),b),c))}s=B.b.gn(a)
b=J.a2(b)
c=J.a2(c)
d=J.a2(d)
d=A.ez(A.a9(A.a9(A.a9(A.a9($.el(),s),b),c),d))
return d},
al(a4,a5,a6){var s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,c,b,a,a0,a1,a2,a3=null
a6=a4.length
s=a5+5
if(a6>=s){r=((a4.charCodeAt(a5+4)^58)*3|a4.charCodeAt(a5)^100|a4.charCodeAt(a5+1)^97|a4.charCodeAt(a5+2)^116|a4.charCodeAt(a5+3)^97)>>>0
if(r===0)return A.fz(a5>0||a6<a6?B.a.i(a4,a5,a6):a4,5,a3).gbb()
else if(r===32)return A.fz(B.a.i(a4,s,a6),0,a3).gbb()}q=A.fm(8,0,!1,t.S)
q[0]=0
p=a5-1
q[1]=p
q[2]=p
q[7]=p
q[3]=a5
q[4]=a5
q[5]=a6
q[6]=a6
if(A.h9(a4,a5,a6,0,q)>=14)q[7]=a6
o=q[1]
if(o>=a5)if(A.h9(a4,a5,o,20,q)===20)q[7]=o
n=q[2]+1
m=q[3]
l=q[4]
k=q[5]
j=q[6]
if(j<k)k=j
if(l<n)l=k
else if(l<=o)l=o+1
if(m<n)m=l
i=q[7]<a5
h=a3
if(i){i=!1
if(!(n>o+3)){p=m>a5
g=0
if(!(p&&m+1===l)){if(!B.a.u(a4,"\\",l))if(n>a5)f=B.a.u(a4,"\\",n-1)||B.a.u(a4,"\\",n-2)
else f=!1
else f=!0
if(!f){if(!(k<a6&&k===l+2&&B.a.u(a4,"..",l)))f=k>l+2&&B.a.u(a4,"/..",k-3)
else f=!0
if(!f)if(o===a5+4){if(B.a.u(a4,"file",a5)){if(n<=a5){if(!B.a.u(a4,"/",l)){e="file:///"
r=3}else{e="file://"
r=2}a4=e+B.a.i(a4,l,a6)
o-=a5
s=r-a5
k+=s
j+=s
a6=a4.length
a5=g
n=7
m=7
l=7}else if(l===k){s=a5===0
s
if(s){a4=B.a.O(a4,l,k,"/");++k;++j;++a6}else{a4=B.a.i(a4,a5,l)+"/"+B.a.i(a4,k,a6)
o-=a5
n-=a5
m-=a5
l-=a5
s=1-a5
k+=s
j+=s
a6=a4.length
a5=g}}h="file"}else if(B.a.u(a4,"http",a5)){if(p&&m+3===l&&B.a.u(a4,"80",m+1)){s=a5===0
s
if(s){a4=B.a.O(a4,m,l,"")
l-=3
k-=3
j-=3
a6-=3}else{a4=B.a.i(a4,a5,m)+B.a.i(a4,l,a6)
o-=a5
n-=a5
m-=a5
s=3+a5
l-=s
k-=s
j-=s
a6=a4.length
a5=g}}h="http"}}else if(o===s&&B.a.u(a4,"https",a5)){if(p&&m+4===l&&B.a.u(a4,"443",m+1)){s=a5===0
s
if(s){a4=B.a.O(a4,m,l,"")
l-=4
k-=4
j-=4
a6-=3}else{a4=B.a.i(a4,a5,m)+B.a.i(a4,l,a6)
o-=a5
n-=a5
m-=a5
s=4+a5
l-=s
k-=s
j-=s
a6=a4.length
a5=g}}h="https"}i=!f}}}}if(i){if(a5>0||a6<a4.length){a4=B.a.i(a4,a5,a6)
o-=a5
n-=a5
m-=a5
l-=a5
k-=a5
j-=a5}return new A.cr(a4,o,n,m,l,k,j,h)}if(h==null)if(o>a5)h=A.j_(a4,a5,o)
else{if(o===a5)A.aH(a4,a5,"Invalid empty scheme")
h=""}d=a3
if(n>a5){c=o+3
b=c<n?A.j0(a4,c,n-1):""
a=A.iV(a4,n,m,!1)
s=m+1
if(s<l){a0=A.fo(B.a.i(a4,s,l),a3)
d=A.iX(a0==null?A.at(A.z("Invalid port",a4,s)):a0,h)}}else{a=a3
b=""}a1=A.iW(a4,l,k,a3,h,a!=null)
a2=k<j?A.eG(a4,k+1,j,a3):a3
return A.eE(h,b,a,d,a1,a2,j<a6?A.iU(a4,j+1,a6):a3)},
it(a){var s,r,q=0,p=null
try{s=A.al(a,q,p)
return s}catch(r){if(A.au(r) instanceof A.R)return null
else throw r}},
fB(a){var s=t.N
return B.c.bV(A.j(a.split("&"),t.s),A.eu(s,s),new A.d_(B.e))},
cd(a,b,c){throw A.a(A.z("Illegal IPv4 address, "+a,b,c))},
iq(a,b,c,d,e){var s,r,q,p,o,n,m,l,k="invalid character"
for(s=d.$flags|0,r=b,q=r,p=0,o=0;;){n=q>=c?0:a.charCodeAt(q)
m=n^48
if(m<=9){if(o!==0||q===r){o=o*10+m
if(o<=255){++q
continue}A.cd("each part must be in the range 0..255",a,r)}A.cd("parts must not have leading zeros",a,r)}if(q===r){if(q===c)break
A.cd(k,a,q)}l=p+1
s&2&&A.O(d)
d[e+p]=o
if(n===46){if(l<4){++q
p=l
r=q
o=0
continue}break}if(q===c){if(l===4)return
break}A.cd(k,a,q)
p=l}A.cd("IPv4 address should contain exactly 4 parts",a,q)},
ir(a,b,c){var s
if(b===c)throw A.a(A.z("Empty IP address",a,b))
if(a.charCodeAt(b)===118){s=A.is(a,b,c)
if(s!=null)throw A.a(s)
return!1}A.fA(a,b,c)
return!0},
is(a,b,c){var s,r,q,p,o="Missing hex-digit in IPvFuture address";++b
for(s=b;;s=r){if(s<c){r=s+1
q=a.charCodeAt(s)
if((q^48)<=9)continue
p=q|32
if(p>=97&&p<=102)continue
if(q===46){if(r-1===b)return new A.R(o,a,r)
s=r
break}return new A.R("Unexpected character",a,r-1)}if(s-1===b)return new A.R(o,a,s)
return new A.R("Missing '.' in IPvFuture address",a,s)}if(s===c)return new A.R("Missing address in IPvFuture address, host, cursor",null,null)
for(;;){if((u.f.charCodeAt(a.charCodeAt(s))&16)!==0){++s
if(s<c)continue
return null}return new A.R("Invalid IPvFuture address character",a,s)}},
fA(a1,a2,a3){var s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,c,b,a="an address must contain at most 8 parts",a0=new A.cZ(a1)
if(a3-a2<2)a0.$2("address is too short",null)
s=new Uint8Array(16)
r=-1
q=0
if(a1.charCodeAt(a2)===58)if(a1.charCodeAt(a2+1)===58){p=a2+2
o=p
r=0
q=1}else{a0.$2("invalid start colon",a2)
p=a2
o=p}else{p=a2
o=p}for(n=0,m=!0;;){l=p>=a3?0:a1.charCodeAt(p)
A:{k=l^48
j=!1
if(k<=9)i=k
else{h=l|32
if(h>=97&&h<=102)i=h-87
else break A
m=j}if(p<o+4){n=n*16+i;++p
continue}a0.$2("an IPv6 part can contain a maximum of 4 hex digits",o)}if(p>o){if(l===46){if(m){if(q<=6){A.iq(a1,o,a3,s,q*2)
q+=2
p=a3
break}a0.$2(a,o)}break}g=q*2
s[g]=B.b.ai(n,8)
s[g+1]=n&255;++q
if(l===58){if(q<8){++p
o=p
n=0
m=!0
continue}a0.$2(a,p)}break}if(l===58){if(r<0){f=q+1;++p
r=q
q=f
o=p
continue}a0.$2("only one wildcard `::` is allowed",p)}if(r!==q-1)a0.$2("missing part",p)
break}if(p<a3)a0.$2("invalid character",p)
if(q<8){if(r<0)a0.$2("an address without a wildcard must contain exactly 8 parts",a3)
e=r+1
d=q-e
if(d>0){c=e*2
b=16-d*2
B.q.bf(s,b,16,s,c)
B.q.bT(s,c,b,0)}}return s},
eE(a,b,c,d,e,f,g){return new A.bz(a,b,c,d,e,f,g)},
fM(a){if(a==="http")return 80
if(a==="https")return 443
return 0},
aH(a,b,c){throw A.a(A.z(c,a,b))},
iX(a,b){if(a!=null&&a===A.fM(b))return null
return a},
iV(a,b,c,d){var s,r,q,p,o,n,m,l
if(b===c)return""
if(a.charCodeAt(b)===91){s=c-1
if(a.charCodeAt(s)!==93)A.aH(a,b,"Missing end `]` to match `[` in host")
r=b+1
q=""
if(a.charCodeAt(r)!==118){p=A.iS(a,r,s)
if(p<s){o=p+1
q=A.fR(a,B.a.u(a,"25",o)?p+3:o,s,"%25")}s=p}n=A.ir(a,r,s)
m=B.a.i(a,r,s)
return"["+(n?m.toLowerCase():m)+q+"]"}for(l=b;l<c;++l)if(a.charCodeAt(l)===58){s=B.a.a4(a,"%",b)
s=s>=b&&s<c?s:c
if(s<c){o=s+1
q=A.fR(a,B.a.u(a,"25",o)?s+3:o,c,"%25")}else q=""
A.fA(a,b,s)
return"["+B.a.i(a,b,s)+q+"]"}return A.j2(a,b,c)},
iS(a,b,c){var s=B.a.a4(a,"%",b)
return s>=b&&s<c?s:c},
fR(a,b,c,d){var s,r,q,p,o,n,m,l,k,j,i=d!==""?new A.B(d):null
for(s=b,r=s,q=!0;s<c;){p=a.charCodeAt(s)
if(p===37){o=A.eH(a,s,!0)
n=o==null
if(n&&q){s+=3
continue}if(i==null)i=new A.B("")
m=i.a+=B.a.i(a,r,s)
if(n)o=B.a.i(a,s,s+3)
else if(o==="%")A.aH(a,s,"ZoneID should not contain % anymore")
i.a=m+o
s+=3
r=s
q=!0}else if(p<127&&(u.f.charCodeAt(p)&1)!==0){if(q&&65<=p&&90>=p){if(i==null)i=new A.B("")
if(r<s){i.a+=B.a.i(a,r,s)
r=s}q=!1}++s}else{l=1
if((p&64512)===55296&&s+1<c){k=a.charCodeAt(s+1)
if((k&64512)===56320){p=65536+((p&1023)<<10)+(k&1023)
l=2}}j=B.a.i(a,r,s)
if(i==null){i=new A.B("")
n=i}else n=i
n.a+=j
m=A.eF(p)
n.a+=m
s+=l
r=s}}if(i==null)return B.a.i(a,b,c)
if(r<c){j=B.a.i(a,r,c)
i.a+=j}n=i.a
return n.charCodeAt(0)==0?n:n},
j2(a,b,c){var s,r,q,p,o,n,m,l,k,j,i,h=u.f
for(s=b,r=s,q=null,p=!0;s<c;){o=a.charCodeAt(s)
if(o===37){n=A.eH(a,s,!0)
m=n==null
if(m&&p){s+=3
continue}if(q==null)q=new A.B("")
l=B.a.i(a,r,s)
if(!p)l=l.toLowerCase()
k=q.a+=l
j=3
if(m)n=B.a.i(a,s,s+3)
else if(n==="%"){n="%25"
j=1}q.a=k+n
s+=j
r=s
p=!0}else if(o<127&&(h.charCodeAt(o)&32)!==0){if(p&&65<=o&&90>=o){if(q==null)q=new A.B("")
if(r<s){q.a+=B.a.i(a,r,s)
r=s}p=!1}++s}else if(o<=93&&(h.charCodeAt(o)&1024)!==0)A.aH(a,s,"Invalid character")
else{j=1
if((o&64512)===55296&&s+1<c){i=a.charCodeAt(s+1)
if((i&64512)===56320){o=65536+((o&1023)<<10)+(i&1023)
j=2}}l=B.a.i(a,r,s)
if(!p)l=l.toLowerCase()
if(q==null){q=new A.B("")
m=q}else m=q
m.a+=l
k=A.eF(o)
m.a+=k
s+=j
r=s}}if(q==null)return B.a.i(a,b,c)
if(r<c){l=B.a.i(a,r,c)
if(!p)l=l.toLowerCase()
q.a+=l}m=q.a
return m.charCodeAt(0)==0?m:m},
j_(a,b,c){var s,r,q
if(b===c)return""
if(!A.fO(a.charCodeAt(b)))A.aH(a,b,"Scheme not starting with alphabetic character")
for(s=b,r=!1;s<c;++s){q=a.charCodeAt(s)
if(!(q<128&&(u.f.charCodeAt(q)&8)!==0))A.aH(a,s,"Illegal scheme character")
if(65<=q&&q<=90)r=!0}a=B.a.i(a,b,c)
return A.iR(r?a.toLowerCase():a)},
iR(a){if(a==="http")return"http"
if(a==="file")return"file"
if(a==="https")return"https"
if(a==="package")return"package"
return a},
j0(a,b,c){return A.bA(a,b,c,16,!1,!1)},
iW(a,b,c,d,e,f){var s,r=e==="file",q=r||f
if(a==null)return r?"/":""
else s=A.bA(a,b,c,128,!0,!0)
if(s.length===0){if(r)return"/"}else if(q&&!B.a.A(s,"/"))s="/"+s
return A.j1(s,e,f)},
j1(a,b,c){var s=b.length===0
if(s&&!c&&!B.a.A(a,"/")&&!B.a.A(a,"\\"))return A.j3(a,!s||c)
return A.j4(a)},
eG(a,b,c,d){if(a!=null){if(d!=null)throw A.a(A.V("Both query and queryParameters specified",null))
return A.bA(a,b,c,256,!0,!1)}if(d==null)return null
return A.iY(d)},
iZ(a){var s={},r=new A.B("")
s.a=""
a.I(0,new A.dJ(new A.dK(s,r)))
s=r.a
return s.charCodeAt(0)==0?s:s},
iU(a,b,c){return A.bA(a,b,c,256,!0,!1)},
eH(a,b,c){var s,r,q,p,o,n=b+2
if(n>=a.length)return"%"
s=a.charCodeAt(b+1)
r=a.charCodeAt(n)
q=A.e7(s)
p=A.e7(r)
if(q<0||p<0)return"%"
o=q*16+p
if(o<127&&(u.f.charCodeAt(o)&1)!==0)return A.a7(c&&65<=o&&90>=o?(o|32)>>>0:o)
if(s>=97||r>=97)return B.a.i(a,b,b+3).toUpperCase()
return null},
eF(a){var s,r,q,p,o,n="0123456789ABCDEF"
if(a<=127){s=new Uint8Array(3)
s[0]=37
s[1]=n.charCodeAt(a>>>4)
s[2]=n.charCodeAt(a&15)}else{if(a>2047)if(a>65535){r=240
q=4}else{r=224
q=3}else{r=192
q=2}s=new Uint8Array(3*q)
for(p=0;--q,q>=0;r=128){o=B.b.bG(a,6*q)&63|r
s[p]=37
s[p+1]=n.charCodeAt(o>>>4)
s[p+2]=n.charCodeAt(o&15)
p+=3}}return A.fv(s,0,null)},
bA(a,b,c,d,e,f){var s=A.fQ(a,b,c,d,e,f)
return s==null?B.a.i(a,b,c):s},
fQ(a,b,c,d,e,f){var s,r,q,p,o,n,m,l,k,j=null,i=u.f
for(s=!e,r=b,q=r,p=j;r<c;){o=a.charCodeAt(r)
if(o<127&&(i.charCodeAt(o)&d)!==0)++r
else{n=1
if(o===37){m=A.eH(a,r,!1)
if(m==null){r+=3
continue}if("%"===m)m="%25"
else n=3}else if(o===92&&f)m="/"
else if(s&&o<=93&&(i.charCodeAt(o)&1024)!==0){A.aH(a,r,"Invalid character")
n=j
m=n}else{if((o&64512)===55296){l=r+1
if(l<c){k=a.charCodeAt(l)
if((k&64512)===56320){o=65536+((o&1023)<<10)+(k&1023)
n=2}}}m=A.eF(o)}if(p==null){p=new A.B("")
l=p}else l=p
l.a=(l.a+=B.a.i(a,q,r))+m
r+=n
q=r}}if(p==null)return j
if(q<c){s=B.a.i(a,q,c)
p.a+=s}s=p.a
return s.charCodeAt(0)==0?s:s},
fP(a){if(B.a.A(a,"."))return!0
return B.a.b2(a,"/.")!==-1},
j4(a){var s,r,q,p,o,n
if(!A.fP(a))return a
s=A.j([],t.s)
for(r=a.split("/"),q=r.length,p=!1,o=0;o<q;++o){n=r[o]
if(n===".."){if(s.length!==0){s.pop()
if(s.length===0)s.push("")}p=!0}else{p="."===n
if(!p)s.push(n)}}if(p)s.push("")
return B.c.b6(s,"/")},
j3(a,b){var s,r,q,p,o,n
if(!A.fP(a))return!b?A.fN(a):a
s=A.j([],t.s)
for(r=a.split("/"),q=r.length,p=!1,o=0;o<q;++o){n=r[o]
if(".."===n){if(s.length!==0&&B.c.gb7(s)!=="..")s.pop()
else s.push("..")
p=!0}else{p="."===n
if(!p)s.push(n.length===0&&s.length===0?"./":n)}}if(s.length===0)return"./"
if(p)s.push("")
if(!b)s[0]=A.fN(s[0])
return B.c.b6(s,"/")},
fN(a){var s,r,q=a.length
if(q>=2&&A.fO(a.charCodeAt(0)))for(s=1;s<q;++s){r=a.charCodeAt(s)
if(r===58)return B.a.i(a,0,s)+"%3A"+B.a.K(a,s+1)
if(r>127||(u.f.charCodeAt(r)&8)===0)break}return a},
iT(a,b){var s,r,q
for(s=0,r=0;r<2;++r){q=a.charCodeAt(b+r)
if(48<=q&&q<=57)s=s*16+q-48
else{q|=32
if(97<=q&&q<=102)s=s*16+q-87
else throw A.a(A.V("Invalid URL encoding",null))}}return s},
eI(a,b,c,d,e){var s,r,q,p,o=b
for(;;){if(!(o<c)){s=!0
break}r=a.charCodeAt(o)
q=!0
if(r<=127)if(r!==37)q=r===43
if(q){s=!1
break}++o}if(s)if(B.e===d)return B.a.i(a,b,c)
else p=new A.bK(B.a.i(a,b,c))
else{p=A.j([],t.t)
for(q=a.length,o=b;o<c;++o){r=a.charCodeAt(o)
if(r>127)throw A.a(A.V("Illegal percent encoding in URI",null))
if(r===37){if(o+3>q)throw A.a(A.V("Truncated URI",null))
p.push(A.iT(a,o+1))
o+=2}else if(r===43)p.push(32)
else p.push(r)}}return B.an.ao(p)},
fO(a){var s=a|32
return 97<=s&&s<=122},
fz(a,b,c){var s,r,q,p,o,n,m,l,k="Invalid MIME type",j=A.j([b-1],t.t)
for(s=a.length,r=b,q=-1,p=null;r<s;++r){p=a.charCodeAt(r)
if(p===44||p===59)break
if(p===47){if(q<0){q=r
continue}throw A.a(A.z(k,a,r))}}if(q<0&&r>b)throw A.a(A.z(k,a,r))
while(p!==44){j.push(r);++r
for(o=-1;r<s;++r){p=a.charCodeAt(r)
if(p===61){if(o<0)o=r}else if(p===59||p===44)break}if(o>=0)j.push(o)
else{n=B.c.gb7(j)
if(p!==44||r!==n+7||!B.a.u(a,"base64",n+1))throw A.a(A.z("Expecting '='",a,r))
break}}j.push(r)
m=r+1
if((j.length&1)===1)a=B.t.c_(a,m,s)
else{l=A.fQ(a,m,s,256,!0,!1)
if(l!=null)a=B.a.O(a,m,s,l)}return new A.cY(a,j,c)},
h9(a,b,c,d,e){var s,r,q
for(s=b;s<c;++s){r=a.charCodeAt(s)^96
if(r>95)r=31
q='\xe1\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\xe1\xe1\xe1\x01\xe1\xe1\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\xe1\xe3\xe1\xe1\x01\xe1\x01\xe1\xcd\x01\xe1\x01\x01\x01\x01\x01\x01\x01\x01\x0e\x03\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01"\x01\xe1\x01\xe1\xac\xe1\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\xe1\xe1\xe1\x01\xe1\xe1\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\xe1\xea\xe1\xe1\x01\xe1\x01\xe1\xcd\x01\xe1\x01\x01\x01\x01\x01\x01\x01\x01\x01\n\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01"\x01\xe1\x01\xe1\xac\xeb\x8b\x8b\x8b\x8b\x8b\x8b\x8b\x8b\x8b\x8b\x8b\x8b\x8b\x8b\x8b\x8b\x8b\x8b\x8b\x8b\x8b\x8b\x8b\x8b\x8b\x8b\xeb\xeb\xeb\x8b\xeb\xeb\x8b\x8b\x8b\x8b\x8b\x8b\x8b\x8b\x8b\x8b\x8b\x8b\x8b\x8b\x8b\x8b\x8b\x8b\x8b\x8b\x8b\x8b\x8b\x8b\x8b\x8b\xeb\x83\xeb\xeb\x8b\xeb\x8b\xeb\xcd\x8b\xeb\x8b\x8b\x8b\x8b\x8b\x8b\x8b\x8b\x92\x83\x8b\x8b\x8b\x8b\x8b\x8b\x8b\x8b\x8b\x8b\xeb\x8b\xeb\x8b\xeb\xac\xeb\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\xeb\xeb\xeb\v\xeb\xeb\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\xebD\xeb\xeb\v\xeb\v\xeb\xcd\v\xeb\v\v\v\v\v\v\v\v\x12D\v\v\v\v\v\v\v\v\v\v\xeb\v\xeb\v\xeb\xac\xe5\x05\x05\x05\x05\x05\x05\x05\x05\x05\x05\x05\x05\x05\x05\x05\x05\x05\x05\x05\x05\x05\x05\x05\x05\x05\x05\xe5\xe5\xe5\x05\xe5D\xe5\xe5\xe5\xe5\xe5\xe5\xe5\xe5\xe5\xe5\xe5\xe5\xe5\xe5\xe5\xe5\xe5\xe5\xe5\xe5\xe5\xe5\xe5\xe5\xe5\xe5\xe8\x8a\xe5\xe5\x05\xe5\x05\xe5\xcd\x05\xe5\x05\x05\x05\x05\x05\x05\x05\x05\x05\x8a\x05\x05\x05\x05\x05\x05\x05\x05\x05\x05f\x05\xe5\x05\xe5\xac\xe5\x05\x05\x05\x05\x05\x05\x05\x05\x05\x05\x05\x05\x05\x05\x05\x05\x05\x05\x05\x05\x05\x05\x05\x05\x05\x05\xe5\xe5\xe5\x05\xe5D\xe5\xe5\xe5\xe5\xe5\xe5\xe5\xe5\xe5\xe5\xe5\xe5\xe5\xe5\xe5\xe5\xe5\xe5\xe5\xe5\xe5\xe5\xe5\xe5\xe5\xe5\xe5\x8a\xe5\xe5\x05\xe5\x05\xe5\xcd\x05\xe5\x05\x05\x05\x05\x05\x05\x05\x05\x05\x8a\x05\x05\x05\x05\x05\x05\x05\x05\x05\x05f\x05\xe5\x05\xe5\xac\xe7\xe7\xe7\xe7\xe7\xe7\xe7\xe7\xe7\xe7\xe7\xe7\xe7\xe7\xe7\xe7\xe7\xe7\xe7\xe7\xe7\xe7\xe7\xe7\xe7\xe7\xe7\xe7\xe7\xe7\xe7\xe7D\xe7\xe7\xe7\xe7\xe7\xe7\xe7\xe7\xe7\xe7\xe7\xe7\xe7\xe7\xe7\xe7\xe7\xe7\xe7\xe7\xe7\xe7\xe7\xe7\xe7\xe7\xe7\x8a\xe7\xe7\xe7\xe7\xe7\xe7\xcd\xe7\xe7\xe7\xe7\xe7\xe7\xe7\xe7\xe7\xe7\xe7\x8a\xe7\x07\x07\x07\x07\x07\x07\x07\x07\x07\xe7\xe7\xe7\xe7\xe7\xac\xe7\xe7\xe7\xe7\xe7\xe7\xe7\xe7\xe7\xe7\xe7\xe7\xe7\xe7\xe7\xe7\xe7\xe7\xe7\xe7\xe7\xe7\xe7\xe7\xe7\xe7\xe7\xe7\xe7\xe7\xe7\xe7D\xe7\xe7\xe7\xe7\xe7\xe7\xe7\xe7\xe7\xe7\xe7\xe7\xe7\xe7\xe7\xe7\xe7\xe7\xe7\xe7\xe7\xe7\xe7\xe7\xe7\xe7\xe7\x8a\xe7\xe7\xe7\xe7\xe7\xe7\xcd\xe7\xe7\xe7\xe7\xe7\xe7\xe7\xe7\xe7\xe7\xe7\x8a\x07\x07\x07\x07\x07\x07\x07\x07\x07\x07\xe7\xe7\xe7\xe7\xe7\xac\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\x05\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\xeb\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\xeb\xeb\xeb\v\xeb\xeb\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\xeb\xea\xeb\xeb\v\xeb\v\xeb\xcd\v\xeb\v\v\v\v\v\v\v\v\x10\xea\v\v\v\v\v\v\v\v\v\v\xeb\v\xeb\v\xeb\xac\xeb\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\xeb\xeb\xeb\v\xeb\xeb\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\xeb\xea\xeb\xeb\v\xeb\v\xeb\xcd\v\xeb\v\v\v\v\v\v\v\v\x12\n\v\v\v\v\v\v\v\v\v\v\xeb\v\xeb\v\xeb\xac\xeb\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\xeb\xeb\xeb\v\xeb\xeb\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\xeb\xea\xeb\xeb\v\xeb\v\xeb\xcd\v\xeb\v\v\v\v\v\v\v\v\v\n\v\v\v\v\v\v\v\v\v\v\xeb\v\xeb\v\xeb\xac\xec\f\f\f\f\f\f\f\f\f\f\f\f\f\f\f\f\f\f\f\f\f\f\f\f\f\f\xec\xec\xec\f\xec\xec\f\f\f\f\f\f\f\f\f\f\f\f\f\f\f\f\f\f\f\f\f\f\f\f\f\f\xec\xec\xec\xec\f\xec\f\xec\xcd\f\xec\f\f\f\f\f\f\f\f\f\xec\f\f\f\f\f\f\f\f\f\f\xec\f\xec\f\xec\f\xed\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\xed\xed\xed\r\xed\xed\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\xed\xed\xed\xed\r\xed\r\xed\xed\r\xed\r\r\r\r\r\r\r\r\r\xed\r\r\r\r\r\r\r\r\r\r\xed\r\xed\r\xed\r\xe1\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\xe1\xe1\xe1\x01\xe1\xe1\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\xe1\xea\xe1\xe1\x01\xe1\x01\xe1\xcd\x01\xe1\x01\x01\x01\x01\x01\x01\x01\x01\x0f\xea\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01"\x01\xe1\x01\xe1\xac\xe1\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\xe1\xe1\xe1\x01\xe1\xe1\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\xe1\xe9\xe1\xe1\x01\xe1\x01\xe1\xcd\x01\xe1\x01\x01\x01\x01\x01\x01\x01\x01\x01\t\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01"\x01\xe1\x01\xe1\xac\xeb\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\xeb\xeb\xeb\v\xeb\xeb\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\xeb\xea\xeb\xeb\v\xeb\v\xeb\xcd\v\xeb\v\v\v\v\v\v\v\v\x11\xea\v\v\v\v\v\v\v\v\v\v\xeb\v\xeb\v\xeb\xac\xeb\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\xeb\xeb\xeb\v\xeb\xeb\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\xeb\xe9\xeb\xeb\v\xeb\v\xeb\xcd\v\xeb\v\v\v\v\v\v\v\v\v\t\v\v\v\v\v\v\v\v\v\v\xeb\v\xeb\v\xeb\xac\xeb\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\xeb\xeb\xeb\v\xeb\xeb\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\xeb\xea\xeb\xeb\v\xeb\v\xeb\xcd\v\xeb\v\v\v\v\v\v\v\v\x13\xea\v\v\v\v\v\v\v\v\v\v\xeb\v\xeb\v\xeb\xac\xeb\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\xeb\xeb\xeb\v\xeb\xeb\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\xeb\xea\xeb\xeb\v\xeb\v\xeb\xcd\v\xeb\v\v\v\v\v\v\v\v\v\xea\v\v\v\v\v\v\v\v\v\v\xeb\v\xeb\v\xeb\xac\xf5\x15\x15\x15\x15\x15\x15\x15\x15\x15\x15\x15\x15\x15\x15\x15\x15\x15\x15\x15\x15\x15\x15\x15\x15\x15\x15\xf5\xf5\xf5\xf5\xf5\xf5\xf5\xf5\xf5\xf5\xf5\xf5\xf5\xf5\xf5\xf5\xf5\xf5\xf5\xf5\xf5\xf5\xf5\xf5\xf5\xf5\xf5\xf5\xf5\xf5\xf5\xf5\xf5\xf5\xf5\xf5\xf5\xf5\xf5\xf5\xf5\xf5\xf5\xf5\xf5\xf5\xf5\xf5\xf5\xf5\xf5\xf5\xf5\xf5\xf5\xf5\xf5\xf5\xf5\xf5\xf5\xf5\xf5\xf5\xf5\xf5\xf5\xf5\xf5\xf5\x15\x15\x15\x15\x15\x15\x15\x15\x15\x15\x15\x15\x15\x15\x15\x15\x15\x15\x15\x15\x15\x15\x15\x15\x15\x15\xf5\xf5\xf5\xf5\xf5\xf5\xf5\xf5\xf5\xf5\xf5\xf5\xf5\xf5\xf5\xf5\xf5\xf5\xf5\xf5\xf5\xf5\xf5\xf5\xf5\xf5\xf5\xf5\xf5\xf5\xf5\xf5\xf5\xf5\xf5\xf5\xf5\xf5\xf5\xf5\xf5\xf5\xf5\xf5\xf5\xf5\xf5\xf5\x15\xf5\x15\x15\xf5\x15\x15\x15\x15\x15\x15\x15\x15\x15\x15\xf5\xf5\xf5\xf5\xf5\xf5'.charCodeAt(d*96+r)
d=q&31
e[q>>>5]=s}return d},
dL:function dL(a){this.a=a},
av:function av(a){this.a=a},
d8:function d8(){},
m:function m(){},
bH:function bH(a){this.a=a},
Y:function Y(){},
I:function I(a,b,c,d){var _=this
_.a=a
_.b=b
_.c=c
_.d=d},
bd:function bd(a,b,c,d,e,f){var _=this
_.e=a
_.f=b
_.a=c
_.b=d
_.c=e
_.d=f},
bO:function bO(a,b,c,d,e){var _=this
_.f=a
_.a=b
_.b=c
_.c=d
_.d=e},
bi:function bi(a){this.a=a},
c9:function c9(a){this.a=a},
bh:function bh(a){this.a=a},
bM:function bM(a){this.a=a},
c4:function c4(){},
bg:function bg(){},
d9:function d9(a){this.a=a},
R:function R(a,b,c){this.a=a
this.b=b
this.c=c},
p:function p(){},
t:function t(){},
k:function k(){},
ct:function ct(){},
B:function B(a){this.a=a},
d_:function d_(a){this.a=a},
cZ:function cZ(a){this.a=a},
bz:function bz(a,b,c,d,e,f,g){var _=this
_.a=a
_.b=b
_.c=c
_.d=d
_.e=e
_.f=f
_.r=g
_.z=_.y=_.w=$},
dK:function dK(a,b){this.a=a
this.b=b},
dJ:function dJ(a){this.a=a},
cY:function cY(a,b,c){this.a=a
this.b=b
this.c=c},
cr:function cr(a,b,c,d,e,f,g,h){var _=this
_.a=a
_.b=b
_.c=c
_.d=d
_.e=e
_.f=f
_.r=g
_.w=h
_.x=null},
ch:function ch(a,b,c,d,e,f,g){var _=this
_.a=a
_.b=b
_.c=c
_.d=d
_.e=e
_.f=f
_.r=g
_.z=_.y=_.w=$},
i5(a,b){var s,r,q,p,o
if(b.length===0)return!1
s=b.split(".")
r=v.G
for(q=s.length,p=0;p<q;++p,r=o){o=r[s[p]]
A.fW(o)
if(o==null)return!1}return a instanceof t.g.a(r)},
cQ:function cQ(a){this.a=a},
D(a){var s
if(typeof a=="function")throw A.a(A.V("Attempting to rewrap a JS function.",null))
s=function(b,c){return function(d){return b(c,d,arguments.length)}}(A.jj,a)
s[$.ek()]=a
return s},
ji(a){return a.$0()},
jj(a,b,c){if(c>=1)return a.$1(b)
return a.$0()},
eh(a,b){var s=new A.x($.q,b.j("x<0>")),r=new A.bk(s,b.j("bk<0>"))
a.then(A.aN(new A.ei(r),1),A.aN(new A.ej(r),1))
return s},
ei:function ei(a){this.a=a},
ej:function ej(a){this.a=a},
o:function o(a,b){this.a=a
this.b=b},
i0(a){var s,r,q,p,o,n,m,l,k="enclosedBy"
if(a.k(0,k)!=null){s=t.a.a(a.k(0,k))
r=new A.cC(A.eO(s.k(0,"name")),B.p[A.eM(s.k(0,"kind"))],A.eO(s.k(0,"href")))}else r=null
q=a.k(0,"name")
p=a.k(0,"qualifiedName")
o=A.eN(a.k(0,"packageRank"))
if(o==null)o=0
n=a.k(0,"href")
m=B.p[A.eM(a.k(0,"kind"))]
l=A.eN(a.k(0,"overriddenDepth"))
if(l==null)l=0
return new A.y(q,p,o,m,n,l,a.k(0,"desc"),r)},
C:function C(a,b){this.a=a
this.b=b},
cF:function cF(a){this.a=a},
cI:function cI(a,b){this.a=a
this.b=b},
cG:function cG(){},
cH:function cH(){},
y:function y(a,b,c,d,e,f,g,h){var _=this
_.a=a
_.b=b
_.c=c
_.d=d
_.e=e
_.f=f
_.r=g
_.w=h},
cC:function cC(a,b,c){this.a=a
this.b=b
this.c=c},
cS:function cS(a){this.a=a},
kh(){var s,r,q,p,o,n,m=v.G,l=m.document.querySelectorAll("pre:has(> code)")
for(s=0;s<l.length;++s){r={}
q=l.item(s)
if(q==null)continue
p=m.document.createElement("button")
p.className="copy-button"
p.setAttribute("aria-label","Copy to clipboard")
o=m.document.createElementNS("http://www.w3.org/2000/svg","svg")
o.setAttribute("class","dartdoc-icon")
o.setAttribute("viewBox","0 -960 960 960")
o.setAttribute("width","1em")
o.setAttribute("height","1em")
o.setAttribute("fill","currentColor")
o.setAttribute("aria-hidden","true")
n=m.document.createElementNS("http://www.w3.org/2000/svg","path")
n.setAttribute("d",u.p)
o.appendChild(n)
p.appendChild(o)
r.a=null
p.addEventListener("click",A.D(new A.ec(r,q,n,p)))
q.insertBefore(p,q.firstChild)}},
ec:function ec(a,b,c,d){var _=this
_.a=a
_.b=b
_.c=c
_.d=d},
eb:function eb(a,b,c){this.a=a
this.b=b
this.c=c},
bC(){var s,r=v.G.document.body
if(r==null)return""
if(J.u(r.getAttribute("data-using-base-href"),"false")){s=r.getAttribute("data-base-href")
return s==null?"":s}return""},
kf(){var s,r,q,p,o,n,m,l,k=$.eK
if(k!=null)k.bR()
$.eK=null
k=$.aI
if(k!=null)k.a1()
$.aI=null
k=v.G
s=k.document.getElementById("search-box")
r=k.document.getElementById("search-body")
q=k.document.getElementById("search-sidebar")
p=t.o
o=t.l
n=o.j("p.E")
m=A.cO(new A.az(A.j([s,r,q],p),o),n)
l=A.cO(new A.az(A.j([s,q,r],p),o),n)
if(m.length===0&&!A.hc(A.al(J.U(k.window.location),0,null),m))return
A.jo()
k=new A.cn(m,l,A.kt(),A.ku(),B.k,A.j([],t.c))
k.bN()
$.eK=k},
jm(a){v.G.window.location.assign(a)},
cw(){var s=0,r=A.eV(t.u),q,p=2,o=[],n,m,l,k
var $async$cw=A.eZ(function(a,b){if(a===1){o.push(b)
s=p}for(;;)switch(s){case 0:p=4
s=7
return A.dT(A.eh(v.G.window.fetch(A.bC()+"index.json"),t.m),$async$cw)
case 7:n=b
if(!J.u(n.status,200)){q=null
s=1
break}s=8
return A.dT(A.eh(n.text(),t.N),$async$cw)
case 8:m=b
q=m
s=1
break
p=2
s=6
break
case 4:p=3
k=o.pop()
q=null
s=1
break
s=6
break
case 3:s=2
break
case 6:case 1:return A.eQ(q,r)
case 2:return A.eP(o.at(-1),r)}})
return A.eR($async$cw,r)},
jo(){var s,r,q=v.G,p=q.document.body
if(p==null)return null
s=q.document.getElementById("dartdoc-search-status")
if(t.m.b(s)){s.textContent=""
return s}r=A.K()
r.id="dartdoc-search-status"
r.setAttribute("role","status")
r.setAttribute("aria-live","polite")
r.setAttribute("aria-atomic","true")
q=r.style
q.position="absolute"
q.width="1px"
q.height="1px"
q.padding="0"
q.margin="-1px"
q.overflow="hidden"
q.setProperty("clip","rect(0, 0, 0, 0)")
q.setProperty("clip-path","inset(50%)")
q.whiteSpace="nowrap"
q.border="0"
p.appendChild(r)
return r},
cv(a){var s,r=$.aI
if(r!=null)r.a1()
$.aI=null
s=v.G.document.getElementById("dartdoc-search-status")
if(t.m.b(s))s.textContent=a},
j8(a){var s=$.aI
if(s!=null)s.a1()
$.aI=A.fw(B.F,new A.dS(a))},
h6(a){var s
A:{if(0===a){s="No search results."
break A}if(1===a){s="1 search result available."
break A}s=""+a+" search results available."
break A}return s},
hc(a,b){if(a.gF().v("search"))return!0
if(B.a.V(a.gJ(),"search.html")&&a.gF().v("q"))return!0
return B.c.al(b,new A.e1())},
hb(a){var s,r,q
for(s=a.length,r=0;r<s;++r){q=a[r]
if(q.offsetParent!=null)return q}return A.eq(a)},
iy(a){var s
a.disabled=!1
a.placeholder="Search API Docs"
a.setAttribute("autocomplete","off")
a.setAttribute("spellcheck","false")
a.classList.add("tt-input")
if(!a.hasAttribute("aria-label")&&!a.hasAttribute("aria-labelledby"))a.setAttribute("aria-label","Search API Docs")
s=A.fZ(a)
A.fY(s,new A.dk(),".tt-search-spinner")
return new A.aF(a,s,A.fY(s,new A.dl(),".tt-search-status"))},
fZ(a){var s,r,q,p,o,n,m=a.parentElement
if(t.m.b(m)){s=m.classList
s=s.contains("tt-wrapper")
r=m}else{r=null
s=!1}if(s)return r
q=J.u(v.G.document.activeElement,a)
p=a.selectionStart
o=a.selectionEnd
n=A.K()
n.classList.add("tt-wrapper")
a.replaceWith(n)
n.appendChild(a)
if(q){a.focus()
if(p!=null&&o!=null)a.setSelectionRange(p,o)}return n},
fY(a,b,c){var s,r=a.querySelector(c)
if(t.m.b(r))return r
s=b.$0()
a.appendChild(s)
return s},
jl(a,b,c){var s,r,q,p,o,n,m,l,k,j=A.K(),i=b.e
if(i==null)i=""
j.setAttribute("data-href",i)
j.classList.add("tt-suggestion")
s=A.eo()
s.classList.add("tt-suggestion-title")
A.eL(s,b.a+" "+b.d.h(0).toLowerCase(),a)
j.appendChild(s)
r=b.w
i=r!=null
if(i){q=A.eo()
q.classList.add("tt-suggestion-container")
p=v.G
q.appendChild(p.document.createTextNode("(in "))
A.eL(q,r.a,a)
q.appendChild(p.document.createTextNode(")"))
j.appendChild(q)}o=b.r
if(o!=null&&o.length!==0){p=v.G
n=p.document.createElement("textarea")
n.innerHTML=o
m=n.value
n=p.document.createElement("blockquote")
n.classList.add("one-line-description")
n.setAttribute("title",m)
A.eL(n,m,a)
j.appendChild(n)}j.addEventListener("mousedown",A.D(new A.dX()))
j.addEventListener("click",A.D(new A.dY(b,c)))
if(i){i=r.a
p=r.b.h(0)
m=r.c
l=A.K()
l.classList.add("tt-container")
n=v.G.document.createElement("p")
n.textContent="Results from "
n.classList.add("tt-container-text")
k=A.en()
k.setAttribute("href",m)
k.textContent=i+" "+p
n.appendChild(k)
l.appendChild(n)
A.jO(l,j)}return j},
jO(a,b){var s,r=a.innerHTML
if(r.length===0)return
s=$.ac.k(0,r)
if(s!=null)s.appendChild(b)
else{a.appendChild(b)
$.ac.q(0,r,a)}},
eL(a,b,c){var s,r,q,p,o,n,m
for(s=c.bi(0,b),r=s.length,q=v.G,p=0;p<s.length;s.length===r||(0,A.N)(s),++p){o=s[p]
n=o.b
if(o.a){m=q.document.createElement("strong")
m.classList.add("tt-highlight")
m.textContent=n
a.appendChild(m)}else a.appendChild(q.document.createTextNode(n))}},
aG:function aG(a,b){this.a=a
this.b=b},
dS:function dS(a){this.a=a},
e1:function e1(){},
aF:function aF(a,b,c){this.a=a
this.b=b
this.c=c},
dk:function dk(){},
dl:function dl(){},
cn:function cn(a,b,c,d,e,f){var _=this
_.a=a
_.b=b
_.c=c
_.d=d
_.e=$
_.f=e
_.r=null
_.w=!1
_.x=f},
du:function du(a,b,c){this.a=a
this.b=b
this.c=c},
dn:function dn(a,b){this.a=a
this.b=b},
dp:function dp(a){this.a=a},
dq:function dq(a){this.a=a},
dr:function dr(a){this.a=a},
ds:function ds(a,b){this.a=a
this.b=b},
dv:function dv(a,b){this.a=a
this.b=b},
dt:function dt(){},
dw:function dw(){},
dA:function dA(a,b,c,d,e){var _=this
_.a=a
_.b=b
_.c=c
_.f=_.e=_.d=$
_.r=null
_.w=""
_.x=d
_.y=e
_.z=-1},
dB:function dB(a,b){this.a=a
this.b=b},
dC:function dC(a,b){this.a=a
this.b=b},
dD:function dD(a,b){this.a=a
this.b=b},
dE:function dE(a,b){this.a=a
this.b=b},
dX:function dX(){},
dY:function dY(a,b){this.a=a
this.b=b},
jv(){var s=v.G,r=s.document.getElementById("sidenav-left-toggle"),q=s.document.querySelector(".sidebar-offcanvas-left"),p=s.document.getElementById("overlay-under-drawer"),o=A.D(new A.dZ(q,p))
if(p!=null)p.addEventListener("click",o)
if(r!=null)r.addEventListener("click",o)},
ju(){var s,r,q,p,o=v.G,n=o.document.body
if(n==null)return
s=n.getAttribute("data-using-base-href")
if(s==null)return
if(s!=="true"){r=n.getAttribute("data-base-href")
if(r==null)return
q=r}else q=""
p=o.document.getElementById("dartdoc-main-content")
if(p==null)return
A.h5(q,p.getAttribute("data-above-sidebar"),o.document.getElementById("dartdoc-sidebar-left-content"))
A.h5(q,p.getAttribute("data-below-sidebar"),o.document.getElementById("dartdoc-sidebar-right"))},
h5(a,b,c){if(b==null||b.length===0||c==null)return
A.eh(v.G.window.fetch(a+b),t.m).c8(new A.e_(c,a),t.P)},
hd(a,b){var s,r,q,p,o,n=A.i5(b,"HTMLAnchorElement")
if(n){n=b.attributes.getNamedItem("href")
s=n==null?null:n.value
if(s==null)return
r=A.it(s)
if(r!=null&&!r.gb5())b.href=a+s}q=b.childNodes
for(p=0;p<q.length;++p){o=q.item(p)
if(o!=null)A.hd(a,o)}},
dZ:function dZ(a,b){this.a=a
this.b=b},
e_:function e_(a,b){this.a=a
this.b=b},
kg(){var s,r,q,p=v.G,o=p.document.body
if(o==null)return
s=p.document.getElementById("theme-button")
if(s==null)s=A.fV(s)
r=new A.ee(o)
s.addEventListener("click",A.D(new A.ed(o,r)))
q=p.window.localStorage.getItem("colorTheme")
if(q!=null)r.$1(q==="true")},
ee:function ee(a){this.a=a},
ed:function ed(a,b){this.a=a
this.b=b},
ho(a){return v.mangledGlobalNames[a]},
kr(a){if(typeof dartPrint=="function"){dartPrint(a)
return}if(typeof console=="object"&&typeof console.log!="undefined"){console.log(a)
return}if(typeof print=="function"){print(a)
return}throw"Unable to print message: "+String(a)},
kw(a){throw A.w(A.fk(a),new Error())},
bG(){throw A.w(A.fk(""),new Error())},
ff(){return v.G.document.createElement("section")},
fg(){return v.G.document.createElement("h2")},
K(){return v.G.document.createElement("div")},
en(){return v.G.document.createElement("a")},
eo(){return v.G.document.createElement("span")},
kp(){A.ju()
A.jv()
A.kf()
var s=v.G.hljs
if(s!=null)s.highlightAll()
A.kg()
A.kh()}},B={}
var w=[A,J,B]
var $={}
A.es.prototype={}
J.bP.prototype={
G(a,b){return a===b},
gn(a){return A.c6(a)},
h(a){return"Instance of '"+A.c7(a)+"'"},
gt(a){return A.aq(A.eS(this))}}
J.bR.prototype={
h(a){return String(a)},
gn(a){return a?519018:218159},
gt(a){return A.aq(t.y)},
$ii:1,
$iT:1}
J.b_.prototype={
G(a,b){return null==b},
h(a){return"null"},
gn(a){return 0},
$ii:1,
$it:1}
J.b2.prototype={$ih:1}
J.a6.prototype={
gn(a){return 0},
h(a){return String(a)}}
J.c5.prototype={}
J.ak.prototype={}
J.a5.prototype={
h(a){var s=a[$.hq()]
if(s==null)s=a[$.ek()]
if(s==null)return this.bk(a)
return"JavaScript function for "+J.U(s)}}
J.b1.prototype={
gn(a){return 0},
h(a){return String(a)}}
J.b3.prototype={
gn(a){return 0},
h(a){return String(a)}}
J.n.prototype={
a2(a,b){return new A.W(a,A.a_(a).j("@<1>").D(b).j("W<1,2>"))},
U(a){a.$flags&1&&A.O(a,"clear","clear")
a.length=0},
b6(a,b){var s,r=A.fm(a.length,"",!1,t.N)
for(s=0;s<a.length;++s)r[s]=A.l(a[s])
return r.join(b)},
bU(a,b,c){var s,r,q=a.length
for(s=b,r=0;r<q;++r){s=c.$2(s,a[r])
if(a.length!==q)throw A.a(A.ag(a))}return s},
bV(a,b,c){return this.bU(a,b,c,t.z)},
E(a,b){return a[b]},
bj(a,b,c){var s=a.length
if(b>s)throw A.a(A.F(b,0,s,"start",null))
if(c<b||c>s)throw A.a(A.F(c,b,s,"end",null))
if(b===c)return A.j([],A.a_(a))
return A.j(a.slice(b,c),A.a_(a))},
gb7(a){var s=a.length
if(s>0)return a[s-1]
throw A.a(A.fh())},
al(a,b){var s,r=a.length
for(s=0;s<r;++s){if(b.$1(a[s]))return!0
if(a.length!==r)throw A.a(A.ag(a))}return!1},
bh(a,b){var s,r,q,p,o
a.$flags&2&&A.O(a,"sort")
s=a.length
if(s<2)return
if(b==null)b=J.jB()
if(s===2){r=a[0]
q=a[1]
if(b.$2(r,q)>0){a[0]=q
a[1]=r}return}p=0
if(A.a_(a).c.b(null))for(o=0;o<a.length;++o)if(a[o]===void 0){a[o]=null;++p}a.sort(A.aN(b,2))
if(p>0)this.bE(a,p)},
bE(a,b){var s,r=a.length
for(;s=r-1,r>0;r=s)if(a[s]===null){a[s]=void 0;--b
if(b===0)break}},
h(a){return A.er(a,"[","]")},
gB(a){return new J.Q(a,a.length,A.a_(a).j("Q<1>"))},
gn(a){return A.c6(a)},
gl(a){return a.length},
k(a,b){if(!(b>=0&&b<a.length))throw A.a(A.f1(a,b))
return a[b]},
q(a,b,c){a.$flags&2&&A.O(a)
if(!(b>=0&&b<a.length))throw A.a(A.f1(a,b))
a[b]=c},
$ic:1,
$if:1}
J.bQ.prototype={
ca(a){var s,r,q
if(!Array.isArray(a))return null
s=a.$flags|0
if((s&4)!==0)r="const, "
else if((s&2)!==0)r="unmodifiable, "
else r=(s&1)!==0?"fixed, ":""
q="Instance of '"+A.c7(a)+"'"
if(r==="")return q
return q+" ("+r+"length: "+a.length+")"}}
J.cK.prototype={}
J.Q.prototype={
gp(){var s=this.d
return s==null?this.$ti.c.a(s):s},
m(){var s,r=this,q=r.a,p=q.length
if(r.b!==p)throw A.a(A.N(q))
s=r.c
if(s>=p){r.d=null
return!1}r.d=q[s]
r.c=s+1
return!0}}
J.b0.prototype={
a3(a,b){var s
if(a<b)return-1
else if(a>b)return 1
else if(a===b){if(a===0){s=this.gau(b)
if(this.gau(a)===s)return 0
if(this.gau(a))return-1
return 1}return 0}else if(isNaN(a)){if(isNaN(b))return 0
return 1}else return-1},
gau(a){return a===0?1/a<0:a<0},
h(a){if(a===0&&1/a<0)return"-0.0"
else return""+a},
gn(a){var s,r,q,p,o=a|0
if(a===o)return o&536870911
s=Math.abs(a)
r=Math.log(s)/0.6931471805599453|0
q=Math.pow(2,r)
p=s<1?s/q:q/s
return((p*9007199254740992|0)+(p*3542243181176521|0))*599197+r*1259&536870911},
a6(a,b){var s=a%b
if(s===0)return 0
if(s>0)return s
return s+b},
aj(a,b){return(a|0)===a?a/b|0:this.bK(a,b)},
bK(a,b){var s=a/b
if(s>=-2147483648&&s<=2147483647)return s|0
if(s>0){if(s!==1/0)return Math.floor(s)}else if(s>-1/0)return Math.ceil(s)
throw A.a(A.bj("Result of truncating division is "+A.l(s)+": "+A.l(a)+" ~/ "+b))},
ai(a,b){var s
if(a>0)s=this.aO(a,b)
else{s=b>31?31:b
s=a>>s>>>0}return s},
bG(a,b){if(0>b)throw A.a(A.k2(b))
return this.aO(a,b)},
aO(a,b){return b>31?0:a>>>b},
gt(a){return A.aq(t.H)},
$ir:1}
J.aZ.prototype={
gt(a){return A.aq(t.S)},
$ii:1,
$ib:1}
J.bS.prototype={
gt(a){return A.aq(t.i)},
$ii:1}
J.a4.prototype={
V(a,b){var s=b.length,r=a.length
if(s>r)return!1
return b===this.K(a,r-s)},
O(a,b,c,d){var s=A.be(b,c,a.length)
return a.substring(0,b)+d+a.substring(s)},
u(a,b,c){var s
if(c<0||c>a.length)throw A.a(A.F(c,0,a.length,null,null))
s=c+b.length
if(s>a.length)return!1
return b===a.substring(c,s)},
A(a,b){return this.u(a,b,0)},
i(a,b,c){return a.substring(b,A.be(b,c,a.length))},
K(a,b){return this.i(a,b,null)},
c9(a){var s,r,q,p=a.trim(),o=p.length
if(o===0)return p
if(p.charCodeAt(0)===133){s=J.i9(p,1)
if(s===o)return""}else s=0
r=o-1
q=p.charCodeAt(r)===133?J.ia(p,r):o
if(s===0&&q===o)return p
return p.substring(s,q)},
aB(a,b){var s,r
if(0>=b)return""
if(b===1||a.length===0)return a
if(b!==b>>>0)throw A.a(B.B)
for(s=a,r="";;){if((b&1)===1)r=s+r
b=b>>>1
if(b===0)break
s+=s}return r},
c0(a,b,c){var s=b-a.length
if(s<=0)return a
return this.aB(c,s)+a},
a4(a,b,c){var s
if(c<0||c>a.length)throw A.a(A.F(c,0,a.length,null,null))
s=a.indexOf(b,c)
return s},
b2(a,b){return this.a4(a,b,0)},
H(a,b){return A.kv(a,b,0)},
a3(a,b){var s
if(a===b)s=0
else s=a<b?-1:1
return s},
h(a){return a},
gn(a){var s,r,q
for(s=a.length,r=0,q=0;q<s;++q){r=r+a.charCodeAt(q)&536870911
r=r+((r&524287)<<10)&536870911
r^=r>>6}r=r+((r&67108863)<<3)&536870911
r^=r>>11
return r+((r&16383)<<15)&536870911},
gt(a){return A.aq(t.N)},
gl(a){return a.length},
$ii:1,
$id:1}
A.aa.prototype={
gB(a){return new A.bJ(J.aR(this.gS()),A.a1(this).j("bJ<1,2>"))},
gl(a){return J.a3(this.gS())},
E(a,b){return A.a1(this).y[1].a(J.f7(this.gS(),b))},
h(a){return J.U(this.gS())}}
A.bJ.prototype={
m(){return this.a.m()},
gp(){return this.$ti.y[1].a(this.a.gp())}}
A.ae.prototype={
gS(){return this.a}}
A.bm.prototype={$ic:1}
A.bl.prototype={
k(a,b){return this.$ti.y[1].a(J.hI(this.a,b))},
q(a,b,c){J.hJ(this.a,b,this.$ti.c.a(c))},
$ic:1,
$if:1}
A.W.prototype={
a2(a,b){return new A.W(this.a,this.$ti.j("@<1>").D(b).j("W<1,2>"))},
gS(){return this.a}}
A.bU.prototype={
h(a){return"LateInitializationError: "+this.a}}
A.bK.prototype={
gl(a){return this.a.length},
k(a,b){return this.a.charCodeAt(b)}}
A.cT.prototype={}
A.c.prototype={}
A.L.prototype={
gB(a){var s=this
return new A.aw(s,s.gl(s),A.a1(s).j("aw<L.E>"))}}
A.aw.prototype={
gp(){var s=this.d
return s==null?this.$ti.c.a(s):s},
m(){var s,r=this,q=r.a,p=J.e4(q),o=p.gl(q)
if(r.b!==o)throw A.a(A.ag(q))
s=r.c
if(s>=o){r.d=null
return!1}r.d=p.E(q,s);++r.c
return!0}}
A.aj.prototype={
gl(a){return J.a3(this.a)},
E(a,b){return this.b.$1(J.f7(this.a,b))}}
A.az.prototype={
gB(a){var s=this.a
return new A.c3(new J.Q(s,3,A.a_(s).j("Q<1>")))}}
A.c3.prototype={
m(){var s,r,q
this.b=null
for(s=this.a,r=s.$ti.c;s.m();){q=s.d
if(q==null)q=r.a(q)
if(q!=null){this.b=q
return!0}}return!1},
gp(){var s=this.b
return s==null?A.at(A.fh()):s}}
A.aY.prototype={}
A.cb.prototype={
q(a,b,c){throw A.a(A.bj("Cannot modify an unmodifiable list"))}}
A.aB.prototype={}
A.bB.prototype={}
A.an.prototype={$r:"+isMatch,text(1,2)",$s:1}
A.cq.prototype={$r:"+item,matchPosition(1,2)",$s:2}
A.aT.prototype={
h(a){return A.ev(this)},
q(a,b,c){A.hW()},
$iA:1}
A.aV.prototype={
gl(a){return this.b.length},
gbA(){var s=this.$keys
if(s==null){s=Object.keys(this.a)
this.$keys=s}return s},
v(a){if("__proto__"===a)return!1
return this.a.hasOwnProperty(a)},
k(a,b){if(!this.v(b))return null
return this.b[this.a[b]]},
I(a,b){var s,r,q=this.gbA(),p=this.b
for(s=q.length,r=0;r<s;++r)b.$2(q[r],p[r])}}
A.cm.prototype={
gp(){var s=this.d
return s==null?this.$ti.c.a(s):s},
m(){var s=this,r=s.c
if(r>=s.b){s.d=null
return!1}s.d=s.a[r]
s.c=r+1
return!0}}
A.aU.prototype={}
A.aW.prototype={
gl(a){return this.b},
gB(a){var s,r=this,q=r.$keys
if(q==null){q=Object.keys(r.a)
r.$keys=q}s=q
return new A.cm(s,s.length,r.$ti.j("cm<1>"))},
H(a,b){if("__proto__"===b)return!1
return this.a.hasOwnProperty(b)}}
A.bf.prototype={}
A.cW.prototype={
C(a){var s,r,q=this,p=new RegExp(q.a).exec(a)
if(p==null)return null
s=Object.create(null)
r=q.b
if(r!==-1)s.arguments=p[r+1]
r=q.c
if(r!==-1)s.argumentsExpr=p[r+1]
r=q.d
if(r!==-1)s.expr=p[r+1]
r=q.e
if(r!==-1)s.method=p[r+1]
r=q.f
if(r!==-1)s.receiver=p[r+1]
return s}}
A.bc.prototype={
h(a){return"Null check operator used on a null value"}}
A.bT.prototype={
h(a){var s,r=this,q="NoSuchMethodError: method not found: '",p=r.b
if(p==null)return"NoSuchMethodError: "+r.a
s=r.c
if(s==null)return q+p+"' ("+r.a+")"
return q+p+"' on '"+s+"' ("+r.a+")"}}
A.ca.prototype={
h(a){var s=this.a
return s.length===0?"Error":"Error: "+s}}
A.cR.prototype={
h(a){return"Throw of null ('"+(this.a===null?"null":"undefined")+"' from JavaScript)"}}
A.aX.prototype={}
A.bs.prototype={
h(a){var s,r=this.b
if(r!=null)return r
r=this.a
s=r!==null&&typeof r==="object"?r.stack:null
return this.b=s==null?"":s},
$ia8:1}
A.af.prototype={
h(a){var s=this.constructor,r=s==null?null:s.name
return"Closure '"+A.hp(r==null?"unknown":r)+"'"},
gcc(){return this},
$C:"$1",
$R:1,
$D:null}
A.cA.prototype={$C:"$0",$R:0}
A.cB.prototype={$C:"$2",$R:2}
A.cV.prototype={}
A.cU.prototype={
h(a){var s=this.$static_name
if(s==null)return"Closure of unknown static method"
return"Closure '"+A.hp(s)+"'"}}
A.aS.prototype={
G(a,b){if(b==null)return!1
if(this===b)return!0
if(!(b instanceof A.aS))return!1
return this.$_target===b.$_target&&this.a===b.a},
gn(a){return(A.hk(this.a)^A.c6(this.$_target))>>>0},
h(a){return"Closure '"+this.$_name+"' of "+("Instance of '"+A.c7(this.a)+"'")}}
A.c8.prototype={
h(a){return"RuntimeError: "+this.a}}
A.ah.prototype={
gl(a){return this.a},
gM(){return new A.ai(this,A.a1(this).j("ai<1>"))},
v(a){var s=this.b
if(s==null)return!1
return s[a]!=null},
k(a,b){var s,r,q,p,o=null
if(typeof b=="string"){s=this.b
if(s==null)return o
r=s[b]
q=r==null?o:r.b
return q}else if(typeof b=="number"&&(b&0x3fffffff)===b){p=this.c
if(p==null)return o
r=p[b]
q=r==null?o:r.b
return q}else return this.bY(b)},
bY(a){var s,r,q=this.d
if(q==null)return null
s=this.bv(q,a)
r=this.b4(s,a)
if(r<0)return null
return s[r].b},
q(a,b,c){var s,r,q,p,o,n,m=this
if(typeof b=="string"){s=m.b
m.aD(s==null?m.b=m.ag():s,b,c)}else if(typeof b=="number"&&(b&0x3fffffff)===b){r=m.c
m.aD(r==null?m.c=m.ag():r,b,c)}else{q=m.d
if(q==null)q=m.d=m.ag()
p=m.b3(b)
o=q[p]
if(o==null)q[p]=[m.ah(b,c)]
else{n=m.b4(o,b)
if(n>=0)o[n].b=c
else o.push(m.ah(b,c))}}},
U(a){var s=this
if(s.a>0){s.b=s.c=s.d=s.e=s.f=null
s.a=0
s.aJ()}},
I(a,b){var s=this,r=s.e,q=s.r
while(r!=null){b.$2(r.a,r.b)
if(q!==s.r)throw A.a(A.ag(s))
r=r.c}},
aD(a,b,c){var s=a[b]
if(s==null)a[b]=this.ah(b,c)
else s.b=c},
aJ(){this.r=this.r+1&1073741823},
ah(a,b){var s=this,r=new A.cN(a,b)
if(s.e==null)s.e=s.f=r
else s.f=s.f.c=r;++s.a
s.aJ()
return r},
b3(a){return J.a2(a)&1073741823},
bv(a,b){return a[this.b3(b)]},
b4(a,b){var s,r
if(a==null)return-1
s=a.length
for(r=0;r<s;++r)if(J.u(a[r].a,b))return r
return-1},
h(a){return A.ev(this)},
ag(){var s=Object.create(null)
s["<non-identifier-key>"]=s
delete s["<non-identifier-key>"]
return s}}
A.cN.prototype={}
A.ai.prototype={
gl(a){return this.a.a},
gB(a){var s=this.a
return new A.bV(s,s.r,s.e)},
H(a,b){return this.a.v(b)}}
A.bV.prototype={
gp(){return this.d},
m(){var s,r=this,q=r.a
if(r.b!==q.r)throw A.a(A.ag(q))
s=r.c
if(s==null){r.d=null
return!1}else{r.d=s.a
r.c=s.c
return!0}}}
A.b5.prototype={
gl(a){return this.a.a},
gB(a){var s=this.a
return new A.b4(s,s.r,s.e)}}
A.b4.prototype={
gp(){return this.d},
m(){var s,r=this,q=r.a
if(r.b!==q.r)throw A.a(A.ag(q))
s=r.c
if(s==null){r.d=null
return!1}else{r.d=s.b
r.c=s.c
return!0}}}
A.e8.prototype={
$1(a){return this.a(a)},
$S:10}
A.e9.prototype={
$2(a,b){return this.a(a,b)},
$S:11}
A.ea.prototype={
$1(a){return this.a(a)},
$S:12}
A.br.prototype={
h(a){return this.aQ(!1)},
aQ(a){var s,r,q,p,o,n=this.bt(),m=this.aI(),l=(a?"Record ":"")+"("
for(s=n.length,r="",q=0;q<s;++q,r=", "){l+=r
p=n[q]
if(typeof p=="string")l=l+p+": "
o=m[q]
l=a?l+A.fp(o):l+A.l(o)}l+=")"
return l.charCodeAt(0)==0?l:l},
bt(){var s,r=this.$s
while($.dx.length<=r)$.dx.push(null)
s=$.dx[r]
if(s==null){s=this.bp()
$.dx[r]=s}return s},
bp(){var s,r,q,p=this.$r,o=p.indexOf("("),n=p.substring(1,o),m=p.substring(o),l=m==="()"?0:m.replace(/[^,]/g,"").length+1,k=A.j(new Array(l),t.f)
for(s=0;s<l;++s)k[s]=s
if(n!==""){r=n.split(",")
s=r.length
for(q=l;s>0;){--q;--s
k[q]=r[s]}}k=A.ib(k,!1,t.K)
k.$flags=3
return k}}
A.cp.prototype={
aI(){return[this.a,this.b]},
G(a,b){if(b==null)return!1
return b instanceof A.cp&&this.$s===b.$s&&J.u(this.a,b.a)&&J.u(this.b,b.b)},
gn(a){return A.ie(this.$s,this.a,this.b,B.i)}}
A.cJ.prototype={
h(a){return"RegExp/"+this.a+"/"+this.b.flags},
gbC(){var s=this,r=s.c
if(r!=null)return r
r=s.b
return s.c=A.fj(s.a,r.multiline,!r.ignoreCase,r.unicode,r.dotAll,"g")},
bs(a,b){var s,r=this.gbC()
r.lastIndex=b
s=r.exec(a)
if(s==null)return null
return new A.co(s)}}
A.co.prototype={
gbS(){var s=this.b
return s.index+s[0].length},
$ifr:1}
A.d3.prototype={
gp(){var s=this.d
return s==null?t.d.a(s):s},
m(){var s,r,q,p,o,n,m=this,l=m.b
if(l==null)return!1
s=m.c
r=l.length
if(s<=r){q=m.a
p=q.bs(l,s)
if(p!=null){m.d=p
o=p.gbS()
if(p.b.index===o){s=!1
if(q.b.unicode){q=m.c
n=q+1
if(n<r){r=l.charCodeAt(q)
if(r>=55296&&r<=56319){s=l.charCodeAt(n)
s=s>=56320&&s<=57343}}}o=(s?o+1:o)+1}m.c=o
return!0}}m.b=m.d=null
return!1}}
A.ax.prototype={
gt(a){return B.ab},
$ii:1}
A.b9.prototype={
bz(a,b,c,d){var s=A.F(b,0,c,d,null)
throw A.a(s)},
aG(a,b,c,d){if(b>>>0!==b||b>c)this.bz(a,b,c,d)}}
A.bW.prototype={
gt(a){return B.ac},
$ii:1}
A.ay.prototype={
gl(a){return a.length},
$iE:1}
A.b7.prototype={
k(a,b){A.a0(b,a,a.length)
return a[b]},
q(a,b,c){a.$flags&2&&A.O(a)
A.a0(b,a,a.length)
a[b]=c},
$ic:1,
$if:1}
A.b8.prototype={
q(a,b,c){a.$flags&2&&A.O(a)
A.a0(b,a,a.length)
a[b]=c},
bf(a,b,c,d,e){var s,r,q
a.$flags&2&&A.O(a,5)
s=a.length
this.aG(a,b,s,"start")
this.aG(a,c,s,"end")
if(b>c)A.at(A.F(b,0,c,null,null))
r=c-b
if(e<0)A.at(A.V(e,null))
if(16-e<r)A.at(A.ey("Not enough elements"))
q=e!==0||16!==r?d.subarray(e,e+r):d
a.set(q,b)
return},
$ic:1,
$if:1}
A.bX.prototype={
gt(a){return B.ad},
$ii:1}
A.bY.prototype={
gt(a){return B.ae},
$ii:1}
A.bZ.prototype={
gt(a){return B.af},
k(a,b){A.a0(b,a,a.length)
return a[b]},
$ii:1}
A.c_.prototype={
gt(a){return B.ag},
k(a,b){A.a0(b,a,a.length)
return a[b]},
$ii:1}
A.c0.prototype={
gt(a){return B.ah},
k(a,b){A.a0(b,a,a.length)
return a[b]},
$ii:1}
A.c1.prototype={
gt(a){return B.aj},
k(a,b){A.a0(b,a,a.length)
return a[b]},
$ii:1}
A.c2.prototype={
gt(a){return B.ak},
k(a,b){A.a0(b,a,a.length)
return a[b]},
$ii:1}
A.ba.prototype={
gt(a){return B.al},
gl(a){return a.length},
k(a,b){A.a0(b,a,a.length)
return a[b]},
$ii:1}
A.bb.prototype={
gt(a){return B.am},
gl(a){return a.length},
k(a,b){A.a0(b,a,a.length)
return a[b]},
$ii:1}
A.bn.prototype={}
A.bo.prototype={}
A.bp.prototype={}
A.bq.prototype={}
A.M.prototype={
j(a){return A.bx(v.typeUniverse,this,a)},
D(a){return A.fL(v.typeUniverse,this,a)}}
A.cj.prototype={}
A.dH.prototype={
h(a){return A.G(this.a,null)}}
A.ci.prototype={
h(a){return this.a}}
A.bt.prototype={$iY:1}
A.d5.prototype={
$1(a){var s=this.a,r=s.a
s.a=null
r.$0()},
$S:5}
A.d4.prototype={
$1(a){var s,r
this.a.a=a
s=this.b
r=this.c
s.firstChild?s.removeChild(r):s.appendChild(r)},
$S:13}
A.d6.prototype={
$0(){this.a.$0()},
$S:2}
A.d7.prototype={
$0(){this.a.$0()},
$S:2}
A.dF.prototype={
bl(a,b){if(self.setTimeout!=null)this.b=self.setTimeout(A.aN(new A.dG(this,b),0),a)
else throw A.a(A.bj("`setTimeout()` not found."))},
a1(){if(self.setTimeout!=null){var s=this.b
if(s==null)return
self.clearTimeout(s)
this.b=null}else throw A.a(A.bj("Canceling a timer."))}}
A.dG.prototype={
$0(){this.a.b=null
this.b.$0()},
$S:0}
A.ce.prototype={
am(a){var s,r=this
if(a==null)a=r.$ti.c.a(a)
if(!r.b)r.a.aE(a)
else{s=r.a
if(r.$ti.j("S<1>").b(a))s.aF(a)
else s.aH(a)}},
an(a,b){var s=this.a
if(this.b)s.aa(new A.J(a,b))
else s.a9(new A.J(a,b))}}
A.dU.prototype={
$1(a){return this.a.$2(0,a)},
$S:3}
A.dV.prototype={
$2(a,b){this.a.$2(1,new A.aX(a,b))},
$S:14}
A.e2.prototype={
$2(a,b){this.a(a,b)},
$S:15}
A.J.prototype={
h(a){return A.l(this.a)},
$im:1,
gP(){return this.b}}
A.cg.prototype={
an(a,b){var s=this.a
if((s.a&30)!==0)throw A.a(A.ey("Future already completed"))
s.a9(A.jA(a,b))},
aT(a){return this.an(a,null)}}
A.bk.prototype={
am(a){var s=this.a
if((s.a&30)!==0)throw A.a(A.ey("Future already completed"))
s.aE(a)}}
A.aD.prototype={
bZ(a){if((this.c&15)!==6)return!0
return this.b.b.az(this.d,a.a)},
bW(a){var s,r=this.e,q=null,p=a.a,o=this.b.b
if(t.Q.b(r))q=o.c4(r,p,a.b)
else q=o.az(r,p)
try{p=q
return p}catch(s){if(t._.b(A.au(s))){if((this.c&1)!==0)throw A.a(A.V("The error handler of Future.then must return a value of the returned future's type","onError"))
throw A.a(A.V("The error handler of Future.catchError must return a value of the future's type","onError"))}else throw s}}}
A.x.prototype={
aA(a,b,c){var s,r,q=$.q
if(q===B.d){if(b!=null&&!t.Q.b(b)&&!t.v.b(b))throw A.a(A.f8(b,"onError",u.c))}else if(b!=null)b=A.jS(b,q)
s=new A.x(q,c.j("x<0>"))
r=b==null?1:3
this.a8(new A.aD(s,r,a,b,this.$ti.j("@<1>").D(c).j("aD<1,2>")))
return s},
c8(a,b){return this.aA(a,null,b)},
aP(a,b,c){var s=new A.x($.q,c.j("x<0>"))
this.a8(new A.aD(s,19,a,b,this.$ti.j("@<1>").D(c).j("aD<1,2>")))
return s},
bF(a){this.a=this.a&1|16
this.c=a},
X(a){this.a=a.a&30|this.a&1
this.c=a.c},
a8(a){var s=this,r=s.a
if(r<=3){a.a=s.c
s.c=a}else{if((r&4)!==0){r=s.c
if((r.a&24)===0){r.a8(a)
return}s.X(r)}A.cx(null,null,s.b,new A.da(s,a))}},
aL(a){var s,r,q,p,o,n=this,m={}
m.a=a
if(a==null)return
s=n.a
if(s<=3){r=n.c
n.c=a
if(r!=null){q=a.a
for(p=a;q!=null;p=q,q=o)o=q.a
p.a=r}}else{if((s&4)!==0){s=n.c
if((s.a&24)===0){s.aL(a)
return}n.X(s)}m.a=n.a_(a)
A.cx(null,null,n.b,new A.de(m,n))}},
Z(){var s=this.c
this.c=null
return this.a_(s)},
a_(a){var s,r,q
for(s=a,r=null;s!=null;r=s,s=q){q=s.a
s.a=r}return r},
aH(a){var s=this,r=s.Z()
s.a=8
s.c=a
A.aE(s,r)},
bo(a){var s,r,q=this
if((a.a&16)!==0){s=q.b===a.b
s=!(s||s)}else s=!1
if(s)return
r=q.Z()
q.X(a)
A.aE(q,r)},
aa(a){var s=this.Z()
this.bF(a)
A.aE(this,s)},
aE(a){if(this.$ti.j("S<1>").b(a)){this.aF(a)
return}this.bm(a)},
bm(a){this.a^=2
A.cx(null,null,this.b,new A.dc(this,a))},
aF(a){A.eB(a,this,!1)
return},
a9(a){this.a^=2
A.cx(null,null,this.b,new A.db(this,a))},
$iS:1}
A.da.prototype={
$0(){A.aE(this.a,this.b)},
$S:0}
A.de.prototype={
$0(){A.aE(this.b,this.a.a)},
$S:0}
A.dd.prototype={
$0(){A.eB(this.a.a,this.b,!0)},
$S:0}
A.dc.prototype={
$0(){this.a.aH(this.b)},
$S:0}
A.db.prototype={
$0(){this.a.aa(this.b)},
$S:0}
A.dh.prototype={
$0(){var s,r,q,p,o,n,m,l,k=this,j=null
try{q=k.a.a
j=q.b.b.c2(q.d)}catch(p){s=A.au(p)
r=A.aO(p)
if(k.c&&k.b.a.c.a===s){q=k.a
q.c=k.b.a.c}else{q=s
o=r
if(o==null)o=A.em(q)
n=k.a
n.c=new A.J(q,o)
q=n}q.b=!0
return}if(j instanceof A.x&&(j.a&24)!==0){if((j.a&16)!==0){q=k.a
q.c=j.c
q.b=!0}return}if(j instanceof A.x){m=k.b.a
l=new A.x(m.b,m.$ti)
j.aA(new A.di(l,m),new A.dj(l),t.n)
q=k.a
q.c=l
q.b=!1}},
$S:0}
A.di.prototype={
$1(a){this.a.bo(this.b)},
$S:5}
A.dj.prototype={
$2(a,b){this.a.aa(new A.J(a,b))},
$S:16}
A.dg.prototype={
$0(){var s,r,q,p,o,n
try{q=this.a
p=q.a
q.c=p.b.b.az(p.d,this.b)}catch(o){s=A.au(o)
r=A.aO(o)
q=s
p=r
if(p==null)p=A.em(q)
n=this.a
n.c=new A.J(q,p)
n.b=!0}},
$S:0}
A.df.prototype={
$0(){var s,r,q,p,o,n,m,l=this
try{s=l.a.a.c
p=l.b
if(p.a.bZ(s)&&p.a.e!=null){p.c=p.a.bW(s)
p.b=!1}}catch(o){r=A.au(o)
q=A.aO(o)
p=l.a.a.c
if(p.a===r){n=l.b
n.c=p
p=n}else{p=r
n=q
if(n==null)n=A.em(p)
m=l.b
m.c=new A.J(p,n)
p=m}p.b=!0}},
$S:0}
A.cf.prototype={}
A.cs.prototype={}
A.dR.prototype={}
A.dy.prototype={
c6(a){var s,r,q
try{if(B.d===$.q){a.$0()
return}A.h7(null,null,this,a)}catch(q){s=A.au(q)
r=A.aO(q)
A.eW(s,r)}},
aR(a){return new A.dz(this,a)},
c3(a){if($.q===B.d)return a.$0()
return A.h7(null,null,this,a)},
c2(a){return this.c3(a,t.z)},
c7(a,b){if($.q===B.d)return a.$1(b)
return A.jU(null,null,this,a,b)},
az(a,b){var s=t.z
return this.c7(a,b,s,s)},
c5(a,b,c){if($.q===B.d)return a.$2(b,c)
return A.jT(null,null,this,a,b,c)},
c4(a,b,c){var s=t.z
return this.c5(a,b,c,s,s,s)},
c1(a){return a},
b9(a){var s=t.z
return this.c1(a,s,s,s)}}
A.dz.prototype={
$0(){return this.a.c6(this.b)},
$S:0}
A.e0.prototype={
$0(){A.hY(this.a,this.b)},
$S:0}
A.e.prototype={
gB(a){return new A.aw(a,this.gl(a),A.aP(a).j("aw<e.E>"))},
E(a,b){return this.k(a,b)},
a2(a,b){return new A.W(a,A.aP(a).j("@<e.E>").D(b).j("W<1,2>"))},
bT(a,b,c,d){var s
A.be(b,c,this.gl(a))
for(s=b;s<c;++s)this.q(a,s,d)},
h(a){return A.er(a,"[","]")},
$ic:1,
$if:1}
A.X.prototype={
I(a,b){var s,r,q,p
for(s=this.gM(),s=s.gB(s),r=A.a1(this).j("X.V");s.m();){q=s.gp()
p=this.k(0,q)
b.$2(q,p==null?r.a(p):p)}},
v(a){return this.gM().H(0,a)},
gl(a){var s=this.gM()
return s.gl(s)},
h(a){return A.ev(this)},
$iA:1}
A.cP.prototype={
$2(a,b){var s,r=this.a
if(!r.a)this.b.a+=", "
r.a=!1
r=this.b
s=A.l(a)
r.a=(r.a+=s)+": "
s=A.l(b)
r.a+=s},
$S:17}
A.cu.prototype={
q(a,b,c){throw A.a(A.bj("Cannot modify unmodifiable map"))}}
A.b6.prototype={
k(a,b){return this.a.k(0,b)},
q(a,b,c){this.a.q(0,b,c)},
v(a){return this.a.v(a)},
gl(a){var s=this.a
return s.gl(s)},
h(a){return this.a.h(0)},
$iA:1}
A.aC.prototype={}
A.aA.prototype={
h(a){return A.er(this,"{","}")},
E(a,b){var s,r
A.ew(b,"index")
s=this.gB(this)
for(r=b;s.m();){if(r===0)return s.gp();--r}throw A.a(A.ep(b,b-r,this,"index"))},
$ic:1}
A.by.prototype={}
A.ck.prototype={
k(a,b){var s,r=this.b
if(r==null)return this.c.k(0,b)
else if(typeof b!="string")return null
else{s=r[b]
return typeof s=="undefined"?this.bD(b):s}},
gl(a){return this.b==null?this.c.a:this.R().length},
gM(){if(this.b==null){var s=this.c
return new A.ai(s,A.a1(s).j("ai<1>"))}return new A.cl(this)},
q(a,b,c){var s,r,q=this
if(q.b==null)q.c.q(0,b,c)
else if(q.v(b)){s=q.b
s[b]=c
r=q.a
if(r==null?s!=null:r!==s)r[b]=null}else q.bL().q(0,b,c)},
v(a){if(this.b==null)return this.c.v(a)
return Object.prototype.hasOwnProperty.call(this.a,a)},
I(a,b){var s,r,q,p,o=this
if(o.b==null)return o.c.I(0,b)
s=o.R()
for(r=0;r<s.length;++r){q=s[r]
p=o.b[q]
if(typeof p=="undefined"){p=A.dW(o.a[q])
o.b[q]=p}b.$2(q,p)
if(s!==o.c)throw A.a(A.ag(o))}},
R(){var s=this.c
if(s==null)s=this.c=A.j(Object.keys(this.a),t.s)
return s},
bL(){var s,r,q,p,o,n=this
if(n.b==null)return n.c
s=A.eu(t.N,t.z)
r=n.R()
for(q=0;p=r.length,q<p;++q){o=r[q]
s.q(0,o,n.k(0,o))}if(p===0)r.push("")
else B.c.U(r)
n.a=n.b=null
return n.c=s},
bD(a){var s
if(!Object.prototype.hasOwnProperty.call(this.a,a))return null
s=A.dW(this.a[a])
return this.b[a]=s}}
A.cl.prototype={
gl(a){return this.a.gl(0)},
E(a,b){var s=this.a
return s.b==null?s.gM().E(0,b):s.R()[b]},
gB(a){var s=this.a
if(s.b==null){s=s.gM()
s=s.gB(s)}else{s=s.R()
s=new J.Q(s,s.length,A.a_(s).j("Q<1>"))}return s},
H(a,b){return this.a.v(b)}}
A.dO.prototype={
$0(){var s,r
try{s=new TextDecoder("utf-8",{fatal:true})
return s}catch(r){}return null},
$S:6}
A.dN.prototype={
$0(){var s,r
try{s=new TextDecoder("utf-8",{fatal:false})
return s}catch(r){}return null},
$S:6}
A.cy.prototype={
c_(a0,a1,a2){var s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,c,b,a="Invalid base64 encoding length "
a2=A.be(a1,a2,a0.length)
s=$.hB()
for(r=a1,q=r,p=null,o=-1,n=-1,m=0;r<a2;r=l){l=r+1
k=a0.charCodeAt(r)
if(k===37){j=l+2
if(j<=a2){i=A.e7(a0.charCodeAt(l))
h=A.e7(a0.charCodeAt(l+1))
g=i*16+h-(h&256)
if(g===37)g=-1
l=j}else g=-1}else g=k
if(0<=g&&g<=127){f=s[g]
if(f>=0){g="ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/".charCodeAt(f)
if(g===k)continue
k=g}else{if(f===-1){if(o<0){e=p==null?null:p.a.length
if(e==null)e=0
o=e+(r-q)
n=r}++m
if(k===61)continue}k=g}if(f!==-2){if(p==null){p=new A.B("")
e=p}else e=p
e.a+=B.a.i(a0,q,r)
d=A.a7(k)
e.a+=d
q=l
continue}}throw A.a(A.z("Invalid base64 data",a0,r))}if(p!=null){e=B.a.i(a0,q,a2)
e=p.a+=e
d=e.length
if(o>=0)A.f9(a0,n,a2,o,m,d)
else{c=B.b.a6(d-1,4)+1
if(c===1)throw A.a(A.z(a,a0,a2))
while(c<4){e+="="
p.a=e;++c}}e=p.a
return B.a.O(a0,a1,a2,e.charCodeAt(0)==0?e:e)}b=a2-a1
if(o>=0)A.f9(a0,n,a2,o,m,b)
else{c=B.b.a6(b,4)
if(c===1)throw A.a(A.z(a,a0,a2))
if(c>1)a0=B.a.O(a0,a2,a2,c===2?"==":"=")}return a0}}
A.cz.prototype={}
A.bL.prototype={}
A.bN.prototype={}
A.cD.prototype={}
A.cL.prototype={
bO(a,b){var s=A.jQ(a,this.gbQ().a)
return s},
gbQ(){return B.J}}
A.cM.prototype={}
A.d0.prototype={}
A.d2.prototype={
ao(a){var s,r,q,p=A.be(0,null,a.length)
if(p===0)return new Uint8Array(0)
s=p*3
r=new Uint8Array(s)
q=new A.dP(r)
if(q.bu(a,0,p)!==p)q.ak()
return new Uint8Array(r.subarray(0,A.jk(0,q.b,s)))}}
A.dP.prototype={
ak(){var s=this,r=s.c,q=s.b,p=s.b=q+1
r.$flags&2&&A.O(r)
r[q]=239
q=s.b=p+1
r[p]=191
s.b=q+1
r[q]=189},
bM(a,b){var s,r,q,p,o=this
if((b&64512)===56320){s=65536+((a&1023)<<10)|b&1023
r=o.c
q=o.b
p=o.b=q+1
r.$flags&2&&A.O(r)
r[q]=s>>>18|240
q=o.b=p+1
r[p]=s>>>12&63|128
p=o.b=q+1
r[q]=s>>>6&63|128
o.b=p+1
r[p]=s&63|128
return!0}else{o.ak()
return!1}},
bu(a,b,c){var s,r,q,p,o,n,m,l,k=this
if(b!==c&&(a.charCodeAt(c-1)&64512)===55296)--c
for(s=k.c,r=s.$flags|0,q=s.length,p=b;p<c;++p){o=a.charCodeAt(p)
if(o<=127){n=k.b
if(n>=q)break
k.b=n+1
r&2&&A.O(s)
s[n]=o}else{n=o&64512
if(n===55296){if(k.b+4>q)break
m=p+1
if(k.bM(o,a.charCodeAt(m)))p=m}else if(n===56320){if(k.b+3>q)break
k.ak()}else if(o<=2047){n=k.b
l=n+1
if(l>=q)break
k.b=l
r&2&&A.O(s)
s[n]=o>>>6|192
k.b=l+1
s[l]=o&63|128}else{n=k.b
if(n+2>=q)break
l=k.b=n+1
r&2&&A.O(s)
s[n]=o>>>12|224
n=k.b=l+1
s[l]=o>>>6&63|128
k.b=n+1
s[n]=o&63|128}}}return p}}
A.d1.prototype={
ao(a){return new A.dM(this.a).br(a,0,null,!0)}}
A.dM.prototype={
br(a,b,c,d){var s,r,q,p,o,n,m=this,l=A.be(b,c,J.a3(a))
if(b===l)return""
if(a instanceof Uint8Array){s=a
r=s
q=0}else{r=A.j6(a,b,l)
l-=b
q=b
b=0}if(l-b>=15){p=m.a
o=A.j5(p,r,b,l)
if(o!=null){if(!p)return o
if(o.indexOf("\ufffd")<0)return o}}o=m.ab(r,b,l,!0)
p=m.b
if((p&1)!==0){n=A.j7(p)
m.b=0
throw A.a(A.z(n,a,q+m.c))}return o},
ab(a,b,c,d){var s,r,q=this
if(c-b>1000){s=B.b.aj(b+c,2)
r=q.ab(a,b,s,!1)
if((q.b&1)!==0)return r
return r+q.ab(a,s,c,d)}return q.bP(a,b,c,d)},
bP(a,b,c,d){var s,r,q,p,o,n,m,l=this,k=65533,j=l.b,i=l.c,h=new A.B(""),g=b+1,f=a[b]
A:for(s=l.a;;){for(;;g=p){r="AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAFFFFFFFFFFFFFFFFGGGGGGGGGGGGGGGGHHHHHHHHHHHHHHHHHHHHHHHHHHHIHHHJEEBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBKCCCCCCCCCCCCDCLONNNMEEEEEEEEEEE".charCodeAt(f)&31
i=j<=32?f&61694>>>r:(f&63|i<<6)>>>0
j=" \x000:XECCCCCN:lDb \x000:XECCCCCNvlDb \x000:XECCCCCN:lDb AAAAA\x00\x00\x00\x00\x00AAAAA00000AAAAA:::::AAAAAGG000AAAAA00KKKAAAAAG::::AAAAA:IIIIAAAAA000\x800AAAAA\x00\x00\x00\x00 AAAAA".charCodeAt(j+r)
if(j===0){q=A.a7(i)
h.a+=q
if(g===c)break A
break}else if((j&1)!==0){if(s)switch(j){case 69:case 67:q=A.a7(k)
h.a+=q
break
case 65:q=A.a7(k)
h.a+=q;--g
break
default:q=A.a7(k)
h.a=(h.a+=q)+q
break}else{l.b=j
l.c=g-1
return""}j=0}if(g===c)break A
p=g+1
f=a[g]}p=g+1
f=a[g]
if(f<128){for(;;){if(!(p<c)){o=c
break}n=p+1
f=a[p]
if(f>=128){o=n-1
p=n
break}p=n}if(o-g<20)for(m=g;m<o;++m){q=A.a7(a[m])
h.a+=q}else{q=A.fv(a,g,o)
h.a+=q}if(o===c)break A
g=p}else g=p}if(d&&j>32)if(s){s=A.a7(k)
h.a+=s}else{l.b=77
l.c=c
return""}l.b=j
l.c=i
s=h.a
return s.charCodeAt(0)==0?s:s}}
A.dL.prototype={
$2(a,b){var s,r
if(typeof b=="string")this.a.set(a,b)
else if(b==null)this.a.set(a,"")
else for(s=J.aR(b),r=this.a;s.m();){b=s.gp()
if(typeof b=="string")r.append(a,b)
else if(b==null)r.append(a,"")
else A.fX(b)}},
$S:7}
A.av.prototype={
G(a,b){if(b==null)return!1
return b instanceof A.av&&this.a===b.a},
gn(a){return B.b.gn(this.a)},
a3(a,b){return B.b.a3(this.a,b.a)},
h(a){var s,r,q,p=this.a,o=p%36e8,n=B.b.aj(o,6e7)
o%=6e7
s=n<10?"0":""
r=B.b.aj(o,1e6)
q=r<10?"0":""
return""+(p/36e8|0)+":"+s+n+":"+q+r+"."+B.a.c0(B.b.h(o%1e6),6,"0")}}
A.d8.prototype={
h(a){return this.ad()}}
A.m.prototype={
gP(){return A.ig(this)}}
A.bH.prototype={
h(a){var s=this.a
if(s!=null)return"Assertion failed: "+A.cE(s)
return"Assertion failed"}}
A.Y.prototype={}
A.I.prototype={
gaf(){return"Invalid argument"+(!this.a?"(s)":"")},
gae(){return""},
h(a){var s=this,r=s.c,q=r==null?"":" ("+r+")",p=s.d,o=p==null?"":": "+A.l(p),n=s.gaf()+q+o
if(!s.a)return n
return n+s.gae()+": "+A.cE(s.gar())},
gar(){return this.b}}
A.bd.prototype={
gar(){return this.b},
gaf(){return"RangeError"},
gae(){var s,r=this.e,q=this.f
if(r==null)s=q!=null?": Not less than or equal to "+A.l(q):""
else if(q==null)s=": Not greater than or equal to "+A.l(r)
else if(q>r)s=": Not in inclusive range "+A.l(r)+".."+A.l(q)
else s=q<r?": Valid value range is empty":": Only valid value is "+A.l(r)
return s}}
A.bO.prototype={
gar(){return this.b},
gaf(){return"RangeError"},
gae(){if(this.b<0)return": index must not be negative"
var s=this.f
if(s===0)return": no indices are valid"
return": index should be less than "+s},
gl(a){return this.f}}
A.bi.prototype={
h(a){return"Unsupported operation: "+this.a}}
A.c9.prototype={
h(a){return"UnimplementedError: "+this.a}}
A.bh.prototype={
h(a){return"Bad state: "+this.a}}
A.bM.prototype={
h(a){var s=this.a
if(s==null)return"Concurrent modification during iteration."
return"Concurrent modification during iteration: "+A.cE(s)+"."}}
A.c4.prototype={
h(a){return"Out of Memory"},
gP(){return null},
$im:1}
A.bg.prototype={
h(a){return"Stack Overflow"},
gP(){return null},
$im:1}
A.d9.prototype={
h(a){return"Exception: "+this.a}}
A.R.prototype={
h(a){var s,r,q,p,o,n,m,l,k,j,i,h=this.a,g=""!==h?"FormatException: "+h:"FormatException",f=this.c,e=this.b
if(typeof e=="string"){if(f!=null)s=f<0||f>e.length
else s=!1
if(s)f=null
if(f==null){if(e.length>78)e=B.a.i(e,0,75)+"..."
return g+"\n"+e}for(r=1,q=0,p=!1,o=0;o<f;++o){n=e.charCodeAt(o)
if(n===10){if(q!==o||!p)++r
q=o+1
p=!1}else if(n===13){++r
q=o+1
p=!0}}g=r>1?g+(" (at line "+r+", character "+(f-q+1)+")\n"):g+(" (at character "+(f+1)+")\n")
m=e.length
for(o=f;o<m;++o){n=e.charCodeAt(o)
if(n===10||n===13){m=o
break}}l=""
if(m-q>78){k="..."
if(f-q<75){j=q+75
i=q}else{if(m-f<75){i=m-75
j=m
k=""}else{i=f-36
j=f+36}l="..."}}else{j=m
i=q
k=""}return g+l+B.a.i(e,i,j)+k+"\n"+B.a.aB(" ",f-i+l.length)+"^\n"}else return f!=null?g+(" (at offset "+A.l(f)+")"):g}}
A.p.prototype={
a2(a,b){return A.hQ(this,A.a1(this).j("p.E"),b)},
gl(a){var s,r=this.gB(this)
for(s=0;r.m();)++s
return s},
E(a,b){var s,r
A.ew(b,"index")
s=this.gB(this)
for(r=b;s.m();){if(r===0)return s.gp();--r}throw A.a(A.ep(b,b-r,this,"index"))},
h(a){return A.i4(this,"(",")")}}
A.t.prototype={
gn(a){return A.k.prototype.gn.call(this,0)},
h(a){return"null"}}
A.k.prototype={$ik:1,
G(a,b){return this===b},
gn(a){return A.c6(this)},
h(a){return"Instance of '"+A.c7(this)+"'"},
gt(a){return A.kd(this)},
toString(){return this.h(this)}}
A.ct.prototype={
h(a){return""},
$ia8:1}
A.B.prototype={
gl(a){return this.a.length},
h(a){var s=this.a
return s.charCodeAt(0)==0?s:s}}
A.d_.prototype={
$2(a,b){var s,r,q,p=B.a.b2(b,"=")
if(p===-1){if(b!=="")a.q(0,A.eI(b,0,b.length,this.a,!0),"")}else if(p!==0){s=B.a.i(b,0,p)
r=B.a.K(b,p+1)
q=this.a
a.q(0,A.eI(s,0,s.length,q,!0),A.eI(r,0,r.length,q,!0))}return a},
$S:18}
A.cZ.prototype={
$2(a,b){throw A.a(A.z("Illegal IPv6 address, "+a,this.a,b))},
$S:19}
A.bz.prototype={
ga0(){var s,r,q,p,o=this,n=o.w
if(n===$){s=o.a
r=s.length!==0?s+":":""
q=o.c
p=q==null
if(!p||s==="file"){s=r+"//"
r=o.b
if(r.length!==0)s=s+r+"@"
if(!p)s+=q
r=o.d
if(r!=null)s=s+":"+A.l(r)}else s=r
s+=o.e
r=o.f
if(r!=null)s=s+"?"+r
r=o.r
if(r!=null)s=s+"#"+r
n=o.w=s.charCodeAt(0)==0?s:s}return n},
gn(a){var s,r=this,q=r.y
if(q===$){s=B.a.gn(r.ga0())
r.y!==$&&A.bG()
r.y=s
q=s}return q},
gF(){var s,r=this,q=r.z
if(q===$){s=r.f
s=A.fB(s==null?"":s)
r.z!==$&&A.bG()
q=r.z=new A.aC(s,t.h)}return q},
gbc(){return this.b},
gaq(){var s=this.c
if(s==null)return""
if(B.a.A(s,"[")&&!B.a.u(s,"v",1))return B.a.i(s,1,s.length-1)
return s},
ga5(){var s=this.d
return s==null?A.fM(this.a):s},
gav(){var s=this.f
return s==null?"":s},
gaV(){var s=this.r
return s==null?"":s},
aw(a){var s,r,q,p,o=this,n=o.a,m=n==="file",l=o.b,k=o.d,j=o.c
if(!(j!=null))j=l.length!==0||k!=null||m?"":null
s=o.e
if(!m)r=j!=null&&s.length!==0
else r=!0
if(r&&!B.a.A(s,"/"))s="/"+s
q=s
p=A.eG(null,0,0,a)
return A.eE(n,l,j,k,q,p,o.r)},
gb5(){if(this.a!==""){var s=this.r
s=(s==null?"":s)===""}else s=!1
return s},
gaY(){return this.c!=null},
gb0(){return this.f!=null},
gaZ(){return this.r!=null},
h(a){return this.ga0()},
G(a,b){var s,r,q,p=this
if(b==null)return!1
if(p===b)return!0
s=!1
if(t.R.b(b))if(p.a===b.ga7())if(p.c!=null===b.gaY())if(p.b===b.gbc())if(p.gaq()===b.gaq())if(p.ga5()===b.ga5())if(p.e===b.gJ()){r=p.f
q=r==null
if(!q===b.gb0()){if(q)r=""
if(r===b.gav()){r=p.r
q=r==null
if(!q===b.gaZ()){s=q?"":r
s=s===b.gaV()}}}}return s},
$icc:1,
ga7(){return this.a},
gJ(){return this.e}}
A.dK.prototype={
$2(a,b){var s=this.b,r=this.a
s.a+=r.a
r.a="&"
r=A.eJ(1,a,B.e,!0)
r=s.a+=r
if(b!=null&&b.length!==0){s.a=r+"="
r=A.eJ(1,b,B.e,!0)
s.a+=r}},
$S:20}
A.dJ.prototype={
$2(a,b){var s,r
if(b==null||typeof b=="string")this.a.$2(a,b)
else for(s=J.aR(b),r=this.a;s.m();)r.$2(a,s.gp())},
$S:7}
A.cY.prototype={
gbb(){var s,r,q,p,o=this,n=null,m=o.c
if(m==null){m=o.a
s=o.b[0]+1
r=B.a.a4(m,"?",s)
q=m.length
if(r>=0){p=A.bA(m,r+1,q,256,!1,!1)
q=r}else p=n
m=o.c=new A.ch("data","",n,n,A.bA(m,s,q,128,!1,!1),p,n)}return m},
h(a){var s=this.a
return this.b[0]===-1?"data:"+s:s}}
A.cr.prototype={
gaY(){return this.c>0},
gb_(){return this.c>0&&this.d+1<this.e},
gb0(){return this.f<this.r},
gaZ(){return this.r<this.a.length},
gb5(){return this.b>0&&this.r>=this.a.length},
ga7(){var s=this.w
return s==null?this.w=this.bq():s},
bq(){var s,r=this,q=r.b
if(q<=0)return""
s=q===4
if(s&&B.a.A(r.a,"http"))return"http"
if(q===5&&B.a.A(r.a,"https"))return"https"
if(s&&B.a.A(r.a,"file"))return"file"
if(q===7&&B.a.A(r.a,"package"))return"package"
return B.a.i(r.a,0,q)},
gbc(){var s=this.c,r=this.b+3
return s>r?B.a.i(this.a,r,s-1):""},
gaq(){var s=this.c
return s>0?B.a.i(this.a,s,this.d):""},
ga5(){var s,r=this
if(r.gb_())return A.km(B.a.i(r.a,r.d+1,r.e))
s=r.b
if(s===4&&B.a.A(r.a,"http"))return 80
if(s===5&&B.a.A(r.a,"https"))return 443
return 0},
gJ(){return B.a.i(this.a,this.e,this.f)},
gav(){var s=this.f,r=this.r
return s<r?B.a.i(this.a,s+1,r):""},
gaV(){var s=this.r,r=this.a
return s<r.length?B.a.K(r,s+1):""},
gF(){if(this.f>=this.r)return B.a7
return new A.aC(A.fB(this.gav()),t.h)},
aw(a){var s,r,q,p,o,n=this,m=null,l=n.ga7(),k=l==="file",j=n.c,i=j>0?B.a.i(n.a,n.b+3,j):"",h=n.gb_()?n.ga5():m
j=n.c
if(j>0)s=B.a.i(n.a,j,n.d)
else s=i.length!==0||h!=null||k?"":m
j=n.a
r=B.a.i(j,n.e,n.f)
if(!k)q=s!=null&&r.length!==0
else q=!0
if(q&&!B.a.A(r,"/"))r="/"+r
p=A.eG(m,0,0,a)
q=n.r
o=q<j.length?B.a.K(j,q+1):m
return A.eE(l,i,s,h,r,p,o)},
gn(a){var s=this.x
return s==null?this.x=B.a.gn(this.a):s},
G(a,b){if(b==null)return!1
if(this===b)return!0
return t.R.b(b)&&this.a===b.h(0)},
h(a){return this.a},
$icc:1}
A.ch.prototype={}
A.cQ.prototype={
h(a){return"Promise was rejected with a value of `"+(this.a?"undefined":"null")+"`."}}
A.ei.prototype={
$1(a){return this.a.am(a)},
$S:3}
A.ej.prototype={
$1(a){if(a==null)return this.a.aT(new A.cQ(a===undefined))
return this.a.aT(a)},
$S:3}
A.o.prototype={
ad(){return"Kind."+this.b},
h(a){var s
switch(this.a){case 0:s="accessor"
break
case 1:s="constant"
break
case 2:s="constructor"
break
case 3:s="class"
break
case 4:s="dynamic"
break
case 5:s="enum"
break
case 6:s="extension"
break
case 7:s="extension type"
break
case 8:s="function"
break
case 9:s="library"
break
case 10:s="method"
break
case 11:s="mixin"
break
case 12:s="Never"
break
case 13:s="package"
break
case 14:s="parameter"
break
case 15:s="prefix"
break
case 16:s="property"
break
case 17:s="SDK"
break
case 18:s="topic"
break
case 19:s="top-level constant"
break
case 20:s="top-level property"
break
case 21:s="typedef"
break
case 22:s="type parameter"
break
default:s=null}return s}}
A.C.prototype={
ad(){return"_MatchPosition."+this.b}}
A.cF.prototype={
aU(a){var s,r,q,p,o,n,m,l,k,j,i
if(a.length===0)return A.j([],t.M)
s=a.toLowerCase()
r=A.j([],t.r)
for(q=this.a,p=q.length,o=s.length>1,n="dart:"+s,m=0;m<q.length;q.length===p||(0,A.N)(q),++m){l=q[m]
k=new A.cI(r,l)
j=l.a.toLowerCase()
i=l.b.toLowerCase()
if(j===s||i===s||j===n)k.$1(B.ao)
else if(o)if(B.a.A(j,s)||B.a.A(i,s))k.$1(B.ap)
else if(B.a.H(j,s)||B.a.H(i,s))k.$1(B.aq)}B.c.bh(r,new A.cG())
q=t.V
q=A.cO(new A.aj(r,new A.cH(),q),q.j("L.E"))
return q}}
A.cI.prototype={
$1(a){this.a.push(new A.cq(this.b,a))},
$S:21}
A.cG.prototype={
$2(a,b){var s,r,q=a.b.a-b.b.a
if(q!==0)return q
s=a.a
r=b.a
q=s.c-r.c
if(q!==0)return q
q=s.gaN()-r.gaN()
if(q!==0)return q
q=s.f-r.f
if(q!==0)return q
return s.a.length-r.a.length},
$S:22}
A.cH.prototype={
$1(a){return a.a},
$S:23}
A.y.prototype={
gaN(){var s=0
switch(this.d.a){case 3:break
case 5:break
case 6:break
case 7:break
case 11:break
case 19:break
case 20:break
case 21:break
case 0:s=1
break
case 1:s=1
break
case 2:s=1
break
case 8:s=1
break
case 10:s=1
break
case 16:s=1
break
case 9:s=2
break
case 13:s=2
break
case 18:s=2
break
case 4:s=3
break
case 12:s=3
break
case 14:s=3
break
case 15:s=3
break
case 17:s=3
break
case 22:s=3
break
default:s=null}return s}}
A.cC.prototype={}
A.cS.prototype={
bi(a,b){var s,r,q,p,o,n,m,l,k,j=b.length
if(j===0)return B.a6
s=this.a
if(s==null)return A.j([new A.an(!1,b)],t.F)
r=A.j([],t.F)
q=new A.d3(s,b,0)
p=t.d
o=0
while(q.m()){n=q.d
m=(n==null?p.a(n):n).b
l=m.index
if(l>o)r.push(new A.an(!1,B.a.i(b,o,l)))
k=m[0]
k.toString
r.push(new A.an(!0,k))
o=l+m[0].length}if(o<j)r.push(new A.an(!1,B.a.K(b,o)))
return r}}
A.ec.prototype={
$1(a){var s,r,q,p,o,n,m=this,l=m.b.querySelector("code"),k=l==null?null:l.textContent
if(k==null)k=""
s=v.G
s.window.navigator.clipboard.writeText(k)
r=m.c
r.setAttribute("d","M382-240 154-468l57-57 171 171 367-367 57 57-424 424Z")
q=m.d
q.classList.add("copied")
p=m.a
o=p.a
if(o!=null)s.window.clearTimeout(o)
s=s.window
q=new A.eb(p,r,q)
if(typeof q=="function")A.at(A.V("Attempting to rewrap a JS function.",null))
n=function(b,c){return function(){return b(c)}}(A.ji,q)
n[$.ek()]=q
p.a=s.setTimeout(n,2000)},
$S:1}
A.eb.prototype={
$0(){this.b.setAttribute("d",u.p)
this.c.classList.remove("copied")
this.a.a=null},
$S:2}
A.aG.prototype={
ad(){return"_LoadState."+this.b}}
A.dS.prototype={
$0(){$.aI=null
var s=v.G.document.getElementById("dartdoc-search-status")
if(t.m.b(s))s.textContent=this.a},
$S:0}
A.e1.prototype={
$1(a){return J.u(v.G.document.activeElement,a)||J.a3(a.value)!==0},
$S:24}
A.aF.prototype={}
A.dk.prototype={
$0(){var s=A.eo()
s.classList.add("tt-search-spinner")
s.setAttribute("aria-hidden","true")
return s},
$S:8}
A.dl.prototype={
$0(){var s=A.K()
s.classList.add("tt-menu")
s.classList.add("tt-search-status")
s.setAttribute("aria-hidden","true")
s.style.display="none"
return s},
$S:8}
A.cn.prototype={
gW(){var s,r,q,p,o=this,n=o.e
if(n===$){s=A.j([],t.W)
for(r=o.a,q=r.length,p=0;p<r.length;r.length===q||(0,A.N)(r),++p)s.push(A.iy(r[p]))
o.e!==$&&A.bG()
o.e=s
n=s}return n},
L(a,b,c){a.addEventListener(b,c)
this.x.push(new A.du(a,b,c))},
bR(){var s,r,q
this.w=!0
for(s=this.x,r=s.length,q=0;q<s.length;s.length===r||(0,A.N)(s),++q)s[q].$0()
B.c.U(s)},
bN(){var s,r,q,p=this
if(p.b.length!==0)p.L(v.G.document,"keydown",A.D(p.gbx()))
for(s=p.gW(),r=s.length,q=0;q<s.length;s.length===r||(0,A.N)(s),++q)p.bn(s[q])
if(A.hc(A.al(J.U(v.G.window.location),0,null),p.a))p.ac()},
bn(a){var s=this,r=a.a,q=r.form
if(q!=null)s.L(q,"submit",A.D(new A.dn(s,r)))
s.L(r,"focus",A.D(new A.dp(s)))
s.L(r,"input",A.D(new A.dq(s)))
s.L(r,"blur",A.D(new A.dr(s)))
s.L(r,"keydown",A.D(new A.ds(s,a)))},
aK(){var s=this.f
if(s===B.k||s===B.m)this.ac()
else if(s===B.l)this.T()},
by(a){var s,r
if(!J.u(a.key,"/"))return
s=v.G.document.activeElement
if(s!=null&&B.aa.H(0,s.nodeName.toLowerCase()))return
a.preventDefault()
r=A.hb(this.b)
if(r!=null)r.focus()
r=this.f
if(r===B.k||r===B.m)this.ac()},
ac(){var s=this
if(s.f===B.f)return
if(s.r==null)s.r=s.Y()},
Y(){return this.bB()},
bB(){var s=0,r=A.eV(t.n),q,p=2,o=[],n=[],m=this,l,k,j,i,h,g,f,e,d,c
var $async$Y=A.eZ(function(a,b){if(a===1){o.push(b)
s=p}for(;;)switch(s){case 0:d={}
m.f=B.l
m.T()
i=A.al(J.U(v.G.window.location),0,null)
if(B.a.V(i.gJ(),"search.html")&&i.gF().v("q"))m.aM("Loading search index\u2026")
h=d.a=!1
l=A.fw(B.E,new A.dv(d,m))
k=null
p=4
s=7
return A.dT(m.c.$0(),$async$Y)
case 7:j=b
if(j!=null){g=J.hK(t.j.a(B.A.bO(j,null)),t.a)
f=g.$ti.j("aj<e.E,y>")
f=A.cO(new A.aj(g,A.ks(),f),f.j("L.E"))
k=new A.cF(f)}n.push(6)
s=5
break
case 4:p=3
c=o.pop()
k=null
n.push(6)
s=5
break
case 3:n=[2]
case 5:p=2
l.a1()
m.r=null
s=n.pop()
break
case 6:if(m.w){s=1
break}if(k==null){A.kr("Could not activate search functionality.")
m.f=B.m
m.T()
if(B.a.V(i.gJ(),"search.html")?i.gF().v("q"):h)m.aM("Failed to load search index.")
A.cv("Failed to load search index.")
s=1
break}m.bw(k,d.a)
case 1:return A.eQ(q,r)
case 2:return A.eP(o.at(-1),r)}})
return A.eR($async$Y,r)},
bw(a1,a2){var s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,c,b,a=this,a0="search.html"
a.f=B.f
a.T()
s=v.G
r=A.al(J.U(s.window.location),0,null)
q=r.gF().k(0,"search")
if(q!=null){p=A.eq(a1.aU(q))
o=p==null?null:p.e
if(o!=null){a.d.$1(A.bC()+o)
return}}for(p=a.gW(),n=p.length,m=a.d,l=t.O,k=t.M,j=0;j<p.length;p.length===n||(0,A.N)(p),++j){i=p[j]
h=A.j([],l)
g=A.j([],k)
f=A.al(s.window.location.href,0,null)
g=new A.dA(a1,f,m,h,g)
h=i.a
h.disabled=!1
h.setAttribute("placeholder","Search API Docs")
h.setAttribute("autocomplete","off")
h.setAttribute("spellcheck","false")
h.classList.add("tt-input")
e=A.fZ(h)
d=e.querySelector('.tt-menu[role="listbox"]')
if(d!=null)d.remove()
d=g.gN()
e.appendChild(d)
g.be(h)
if(B.a.V(f.gJ(),a0)&&f.gF().v("q")){c=f.gF().k(0,"q")
b=c!=null
if(b){$.eY=$.aL
g.bX(c,!0)
g.bg(c)
d.style.display="none"
d.setAttribute("aria-expanded","false")
$.eY=10}}else b=!1
if(!b&&J.a3(h.value)!==0&&J.u(s.document.activeElement,h))g.aX(h.value,!0)}if(B.a.V(r.gJ(),a0)&&r.gF().v("q")||B.c.al(p,new A.dt()))A.cv(A.h6($.aL))
else if(a2)A.cv("Search index ready.")},
T(){var s=this
switch(s.f.a){case 0:return
case 1:s.bJ()
break
case 2:s.bH()
break
case 3:s.bI()
break}},
bJ(){var s,r,q,p,o,n,m,l,k,j,i=A.hb(this.b)
if(i==null)i=A.eq(this.a)
s=this.gW()
r=B.c.al(s,new A.dw())
for(q=s.length,p=v.G,o=0;o<s.length;s.length===q||(0,A.N)(s),++o){n=s[o]
m=n.a
l=J.u(p.document.activeElement,m)
if(r)k=l||J.a3(m.value)!==0
else k=m===i
m.setAttribute("aria-busy","true")
m.placeholder="Search API Docs"
n.b.classList.toggle("is-loading",k)
m=l&&J.hN(m.value).length!==0
j=n.c
if(m){j.textContent="Loading search index\u2026"
j.classList.remove("is-error")
j.style.display="block"}else j.style.display="none"}},
bH(){var s,r,q,p,o,n,m
for(s=this.gW(),r=s.length,q=v.G,p=0;p<s.length;s.length===r||(0,A.N)(s),++p){o=s[p]
n=o.a
n.removeAttribute("aria-busy")
n.placeholder="Failed to initialize search"
o.b.classList.remove("is-loading")
m=o.c
if(J.u(q.document.activeElement,n)){m.textContent="Failed to load search index. Type or refocus to retry."
m.classList.add("is-error")
m.style.display="block"}else m.style.display="none"}},
bI(){var s,r,q,p,o
for(s=this.gW(),r=s.length,q=0;q<s.length;s.length===r||(0,A.N)(s),++q){p=s[q]
o=p.a
o.removeAttribute("aria-busy")
o.placeholder="Search API Docs"
p.b.classList.remove("is-loading")
o=p.c
o.textContent=""
o.classList.remove("is-error")
o.style.display="none"}},
aM(a){var s,r=v.G.document.getElementById("dartdoc-main-content")
if(r==null)return
r.textContent=""
s=A.ff()
s.classList.add("search-summary")
r.appendChild(s)
s=A.fg()
s.textContent="Search Results"
r.appendChild(s)
s=A.K()
s.classList.add("search-summary")
s.textContent=a
r.appendChild(s)}}
A.du.prototype={
$0(){return this.a.removeEventListener(this.b,this.c)},
$S:0}
A.dn.prototype={
$1(a){var s,r
a.preventDefault()
s=this.a
if(s.f!==B.f){r=this.b.value
s.d.$1(A.bC()+"search.html?q="+A.eJ(1,r,B.e,!0))}},
$S:1}
A.dp.prototype={
$1(a){this.a.aK()},
$S:1}
A.dq.prototype={
$1(a){this.a.aK()},
$S:1}
A.dr.prototype={
$1(a){var s=this.a
if(s.f!==B.f)s.T()},
$S:1}
A.ds.prototype={
$1(a){if(this.a.f!==B.f&&J.u(a.type,"keydown")&&J.u(a.code,"Escape"))this.b.c.style.display="none"},
$S:1}
A.dv.prototype={
$0(){var s=this.b
if(s.f===B.l&&!s.w){this.a.a=!0
A.cv("Loading search index\u2026")}},
$S:0}
A.dt.prototype={
$1(a){var s=a.a
return J.u(v.G.document.activeElement,s)&&J.a3(s.value)!==0},
$S:9}
A.dw.prototype={
$1(a){var s=a.a
return J.u(v.G.document.activeElement,s)||J.a3(s.value)!==0},
$S:9}
A.dA.prototype={
gN(){var s,r=this,q=r.d
if(q===$){s=A.K()
s.setAttribute("role","listbox")
s.setAttribute("aria-expanded","false")
s.style.display="none"
s.classList.add("tt-menu")
s.appendChild(r.gb8())
s.appendChild(r.gaC())
r.d!==$&&A.bG()
r.d=s
q=s}return q},
gb8(){var s,r=this.e
if(r===$){s=A.K()
s.classList.add("enter-search-message")
this.e!==$&&A.bG()
this.e=s
r=s}return r},
gaC(){var s,r=this.f
if(r===$){s=A.K()
s.classList.add("tt-search-results")
this.f!==$&&A.bG()
this.f=s
r=s}return r},
bg(a){var s,r,q,p,o=v.G.document.getElementById("dartdoc-main-content")
if(o==null)return
o.textContent=""
s=A.ff()
s.classList.add("search-summary")
o.appendChild(s)
s=A.fg()
s.textContent="Search Results"
o.appendChild(s)
s=A.K()
s.classList.add("search-summary")
s.textContent=""+$.aL+' results for "'+a+'"'
o.appendChild(s)
if($.ac.a!==0)for(s=new A.b4($.ac,$.ac.r,$.ac.e);s.m();)o.appendChild(s.d)
else{r=A.K()
r.classList.add("search-summary")
r.textContent='There was not a match for "'+a+'". Want to try searching from additional Dart-related sites? '
q=A.al("https://dart.dev/search?cx=011220921317074318178%3A_yy-tmb5t_i&ie=UTF-8&hl=en&q=",0,null).aw(A.fl(["q",a],t.N,t.z))
p=A.en()
p.setAttribute("href",q.ga0())
p.textContent="Search on dart.dev."
r.appendChild(p)
o.appendChild(r)}},
b1(){var s=this.gN()
s.style.display="none"
s.setAttribute("aria-expanded","false")
return s},
ba(a,b,c){var s,r,q,p,o,n,m=this
m.y=A.j([],t.M)
s=m.x
B.c.U(s)
$.ac.U(0)
r=m.gaC()
r.textContent=""
if(b.length===0){m.b1()
return}q=new A.cS(a.length===0?null:A.fs(A.hn(a),!1))
for(p=b.length,o=m.c,n=0;n<b.length;b.length===p||(0,A.N)(b),++n)s.push(A.jl(q,b[n],o))
for(p=J.aR(c?new A.b5($.ac,A.a1($.ac).j("b5<2>")):s);p.m();)r.appendChild(p.gp())
m.y=b
m.z=-1
if(r.hasChildNodes()){r=m.gN()
r.style.display="block"
r.setAttribute("aria-expanded","true")}r=$.aL
r=r>10?'Press "Enter" key to see all '+r+" results":""
m.gb8().textContent=r},
cb(a,b){return this.ba(a,b,!1)},
ap(a,b,c){var s,r,q,p=this
if(p.w===a&&!b)return
if(a.length===0){p.w=""
$.aL=0
p.cb("",A.j([],t.M))
if(!c&&!b)A.cv("")
return}s=p.a.aU(a)
r=s.length
$.aL=r
q=$.eY
if(r>q)s=B.c.bj(s,0,q)
p.w=a
p.ba(a,s,c)
if(!c&&!b)A.j8(A.h6($.aL))},
bX(a,b){return this.ap(a,!1,b)},
aX(a,b){return this.ap(a,b,!1)},
aW(a){return this.ap(a,!1,!1)},
aS(a){var s,r=this
r.z=-1
s=r.r
if(s!=null){a.value=s
r.r=null}r.b1()},
be(a){var s=this
a.addEventListener("focus",A.D(new A.dB(s,a)))
a.addEventListener("blur",A.D(new A.dC(s,a)))
a.addEventListener("input",A.D(new A.dD(s,a)))
a.addEventListener("keydown",A.D(new A.dE(s,a)))}}
A.dB.prototype={
$1(a){this.a.aX(this.b.value,!0)},
$S:1}
A.dC.prototype={
$1(a){this.a.aS(this.b)},
$S:1}
A.dD.prototype={
$1(a){this.a.aW(this.b.value)},
$S:1}
A.dE.prototype={
$1(a){var s,r,q,p,o,n,m,l,k,j,i,h,g=this
if(!J.u(a.type,"keydown"))return
if(J.u(a.code,"Enter")){a.preventDefault()
s=g.a
r=s.z
if(r!==-1){q=s.x[r].getAttribute("data-href")
if(q!=null)s.c.$1(A.bC()+q)
return}else{s.c.$1(A.al(A.bC()+"search.html",0,null).aw(A.fl(["q",s.w],t.N,t.z)).ga0())
return}}s=g.a
r=s.x
p=r.length-1
o=s.z
if(J.u(a.code,"ArrowUp")){n=s.z
if(n===-1)s.z=p
else s.z=n-1}else if(J.u(a.code,"ArrowDown")){n=s.z
if(n===p)s.z=-1
else s.z=n+1}else if(J.u(a.code,"Escape"))s.aS(g.b)
else{if(s.r!=null){s.r=null
s.aW(g.b.value)}return}n=o!==-1
if(n)r[o].classList.remove("tt-cursor")
m=s.z
if(m!==-1){l=r[m]
l.classList.add("tt-cursor")
r=s.z
if(r===0)s.gN().scrollTop=0
else if(r===p){r=s.gN()
r.scrollTop=r.scrollHeight}else{k=l.offsetTop
j=s.gN().offsetHeight
if(k<j||j<k+l.offsetHeight)l.scrollIntoView()}if(s.r==null)s.r=g.b.value
g.b.value=s.y[s.z].a}else{i=s.r
if(i!=null){r=n
h=i}else{h=null
r=!1}if(r){g.b.value=h
s.r=null}}a.preventDefault()},
$S:1}
A.dX.prototype={
$1(a){a.preventDefault()},
$S:1}
A.dY.prototype={
$1(a){var s=this.a.e
if(s!=null){this.b.$1(A.bC()+s)
a.preventDefault()}},
$S:1}
A.dZ.prototype={
$1(a){var s=this.a
if(s!=null)s.classList.toggle("active")
s=this.b
if(s!=null)s.classList.toggle("active")},
$S:1}
A.e_.prototype={
$1(a){return this.bd(a)},
bd(a){var s=0,r=A.eV(t.P),q,p=this,o,n,m
var $async$$1=A.eZ(function(b,c){if(b===1)return A.eP(c,r)
for(;;)switch(s){case 0:if(!J.u(a.status,200)){o=A.en()
o.href="https://dart.dev/tools/dart-doc#troubleshoot"
o.text="Failed to load sidebar. Visit dart.dev for help troubleshooting."
p.a.appendChild(o)
s=1
break}s=3
return A.dT(A.eh(a.text(),t.N),$async$$1)
case 3:n=c
m=A.K()
m.innerHTML=n
A.hd(p.b,m)
p.a.appendChild(m)
case 1:return A.eQ(q,r)}})
return A.eR($async$$1,r)},
$S:26}
A.ee.prototype={
$1(a){var s=this.a,r=v.G
if(a){s.classList.remove("light-theme")
s.classList.add("dark-theme")
r.window.localStorage.setItem("colorTheme","true")}else{s.classList.remove("dark-theme")
s.classList.add("light-theme")
r.window.localStorage.setItem("colorTheme","false")}},
$S:27}
A.ed.prototype={
$1(a){this.b.$1(!this.a.classList.contains("dark-theme"))},
$S:1};(function aliases(){var s=J.a6.prototype
s.bk=s.h})();(function installTearOffs(){var s=hunkHelpers._static_2,r=hunkHelpers._static_1,q=hunkHelpers._static_0,p=hunkHelpers._instance_1u
s(J,"jB","i8",28)
r(A,"k3","iv",4)
r(A,"k4","iw",4)
r(A,"k5","ix",4)
q(A,"hf","jY",0)
r(A,"ks","i0",29)
r(A,"ku","jm",30)
q(A,"kt","cw",31)
p(A.cn.prototype,"gbx","by",25)})();(function inheritance(){var s=hunkHelpers.mixin,r=hunkHelpers.inherit,q=hunkHelpers.inheritMany
r(A.k,null)
q(A.k,[A.es,J.bP,A.bf,J.Q,A.p,A.bJ,A.m,A.e,A.cT,A.aw,A.c3,A.aY,A.cb,A.br,A.aT,A.cm,A.aA,A.cW,A.cR,A.aX,A.bs,A.af,A.X,A.cN,A.bV,A.b4,A.cJ,A.co,A.d3,A.M,A.cj,A.dH,A.dF,A.ce,A.J,A.cg,A.aD,A.x,A.cf,A.cs,A.dR,A.cu,A.b6,A.bL,A.bN,A.dP,A.dM,A.av,A.d8,A.c4,A.bg,A.d9,A.R,A.t,A.ct,A.B,A.bz,A.cY,A.cr,A.cQ,A.cF,A.y,A.cC,A.cS,A.aF,A.cn,A.dA])
q(J.bP,[J.bR,J.b_,J.b2,J.b1,J.b3,J.b0,J.a4])
q(J.b2,[J.a6,J.n,A.ax,A.b9])
q(J.a6,[J.c5,J.ak,J.a5])
r(J.bQ,A.bf)
r(J.cK,J.n)
q(J.b0,[J.aZ,J.bS])
q(A.p,[A.aa,A.c,A.az])
q(A.aa,[A.ae,A.bB])
r(A.bm,A.ae)
r(A.bl,A.bB)
r(A.W,A.bl)
q(A.m,[A.bU,A.Y,A.bT,A.ca,A.c8,A.ci,A.bH,A.I,A.bi,A.c9,A.bh,A.bM])
r(A.aB,A.e)
r(A.bK,A.aB)
q(A.c,[A.L,A.ai,A.b5])
q(A.L,[A.aj,A.cl])
r(A.cp,A.br)
q(A.cp,[A.an,A.cq])
r(A.aV,A.aT)
r(A.aU,A.aA)
r(A.aW,A.aU)
r(A.bc,A.Y)
q(A.af,[A.cA,A.cB,A.cV,A.e8,A.ea,A.d5,A.d4,A.dU,A.di,A.ei,A.ej,A.cI,A.cH,A.ec,A.e1,A.dn,A.dp,A.dq,A.dr,A.ds,A.dt,A.dw,A.dB,A.dC,A.dD,A.dE,A.dX,A.dY,A.dZ,A.e_,A.ee,A.ed])
q(A.cV,[A.cU,A.aS])
q(A.X,[A.ah,A.ck])
q(A.cB,[A.e9,A.dV,A.e2,A.dj,A.cP,A.dL,A.d_,A.cZ,A.dK,A.dJ,A.cG])
q(A.b9,[A.bW,A.ay])
q(A.ay,[A.bn,A.bp])
r(A.bo,A.bn)
r(A.b7,A.bo)
r(A.bq,A.bp)
r(A.b8,A.bq)
q(A.b7,[A.bX,A.bY])
q(A.b8,[A.bZ,A.c_,A.c0,A.c1,A.c2,A.ba,A.bb])
r(A.bt,A.ci)
q(A.cA,[A.d6,A.d7,A.dG,A.da,A.de,A.dd,A.dc,A.db,A.dh,A.dg,A.df,A.dz,A.e0,A.dO,A.dN,A.eb,A.dS,A.dk,A.dl,A.du,A.dv])
r(A.bk,A.cg)
r(A.dy,A.dR)
r(A.by,A.b6)
r(A.aC,A.by)
q(A.bL,[A.cy,A.cD,A.cL])
q(A.bN,[A.cz,A.cM,A.d2,A.d1])
r(A.d0,A.cD)
q(A.I,[A.bd,A.bO])
r(A.ch,A.bz)
q(A.d8,[A.o,A.C,A.aG])
s(A.aB,A.cb)
s(A.bB,A.e)
s(A.bn,A.e)
s(A.bo,A.aY)
s(A.bp,A.e)
s(A.bq,A.aY)
s(A.by,A.cu)})()
var v={G:typeof self!="undefined"?self:globalThis,typeUniverse:{eC:new Map(),tR:{},eT:{},tPV:{},sEA:[]},mangledGlobalNames:{b:"int",r:"double",hj:"num",d:"String",T:"bool",t:"Null",f:"List",k:"Object",A:"Map",h:"JSObject"},mangledNames:{},types:["~()","t(h)","t()","~(@)","~(~())","t(@)","@()","~(d,@)","h()","T(aF)","@(@)","@(@,d)","@(d)","t(~())","t(@,a8)","~(b,@)","t(k,a8)","~(k?,k?)","A<d,d>(A<d,d>,d)","0&(d,b?)","~(d,d?)","~(C)","b(+item,matchPosition(y,C),+item,matchPosition(y,C))","y(+item,matchPosition(y,C))","T(h)","~(h)","S<t>(h)","~(T)","b(@,@)","y(A<d,@>)","~(d)","S<d?>()"],interceptorsByTag:null,leafTags:null,arrayRti:Symbol("$ti"),rttc:{"2;isMatch,text":(a,b)=>c=>c instanceof A.an&&a.b(c.a)&&b.b(c.b),"2;item,matchPosition":(a,b)=>c=>c instanceof A.cq&&a.b(c.a)&&b.b(c.b)}}
A.iO(v.typeUniverse,JSON.parse('{"c5":"a6","ak":"a6","a5":"a6","kD":"ax","bR":{"T":[],"i":[]},"b_":{"t":[],"i":[]},"b2":{"h":[]},"a6":{"h":[]},"n":{"f":["1"],"c":["1"],"h":[]},"bQ":{"bf":[]},"cK":{"n":["1"],"f":["1"],"c":["1"],"h":[]},"b0":{"r":[]},"aZ":{"r":[],"b":[],"i":[]},"bS":{"r":[],"i":[]},"a4":{"d":[],"i":[]},"aa":{"p":["2"]},"ae":{"aa":["1","2"],"p":["2"],"p.E":"2"},"bm":{"ae":["1","2"],"aa":["1","2"],"c":["2"],"p":["2"],"p.E":"2"},"bl":{"e":["2"],"f":["2"],"aa":["1","2"],"c":["2"],"p":["2"]},"W":{"bl":["1","2"],"e":["2"],"f":["2"],"aa":["1","2"],"c":["2"],"p":["2"],"e.E":"2","p.E":"2"},"bU":{"m":[]},"bK":{"e":["b"],"f":["b"],"c":["b"],"e.E":"b"},"c":{"p":["1"]},"L":{"c":["1"],"p":["1"]},"aj":{"L":["2"],"c":["2"],"p":["2"],"p.E":"2","L.E":"2"},"az":{"p":["1"],"p.E":"1"},"aB":{"e":["1"],"f":["1"],"c":["1"]},"aT":{"A":["1","2"]},"aV":{"A":["1","2"]},"aU":{"aA":["1"],"c":["1"]},"aW":{"aA":["1"],"c":["1"]},"bc":{"Y":[],"m":[]},"bT":{"m":[]},"ca":{"m":[]},"bs":{"a8":[]},"c8":{"m":[]},"ah":{"X":["1","2"],"A":["1","2"],"X.V":"2"},"ai":{"c":["1"],"p":["1"],"p.E":"1"},"b5":{"c":["1"],"p":["1"],"p.E":"1"},"co":{"fr":[]},"ax":{"h":[],"i":[]},"b9":{"h":[]},"bW":{"h":[],"i":[]},"ay":{"E":["1"],"h":[]},"b7":{"e":["r"],"f":["r"],"E":["r"],"c":["r"],"h":[]},"b8":{"e":["b"],"f":["b"],"E":["b"],"c":["b"],"h":[]},"bX":{"e":["r"],"f":["r"],"E":["r"],"c":["r"],"h":[],"i":[],"e.E":"r"},"bY":{"e":["r"],"f":["r"],"E":["r"],"c":["r"],"h":[],"i":[],"e.E":"r"},"bZ":{"e":["b"],"f":["b"],"E":["b"],"c":["b"],"h":[],"i":[],"e.E":"b"},"c_":{"e":["b"],"f":["b"],"E":["b"],"c":["b"],"h":[],"i":[],"e.E":"b"},"c0":{"e":["b"],"f":["b"],"E":["b"],"c":["b"],"h":[],"i":[],"e.E":"b"},"c1":{"e":["b"],"f":["b"],"E":["b"],"c":["b"],"h":[],"i":[],"e.E":"b"},"c2":{"e":["b"],"f":["b"],"E":["b"],"c":["b"],"h":[],"i":[],"e.E":"b"},"ba":{"e":["b"],"f":["b"],"E":["b"],"c":["b"],"h":[],"i":[],"e.E":"b"},"bb":{"e":["b"],"f":["b"],"E":["b"],"c":["b"],"h":[],"i":[],"e.E":"b"},"ci":{"m":[]},"bt":{"Y":[],"m":[]},"J":{"m":[]},"bk":{"cg":["1"]},"x":{"S":["1"]},"e":{"f":["1"],"c":["1"]},"X":{"A":["1","2"]},"b6":{"A":["1","2"]},"aC":{"A":["1","2"]},"aA":{"c":["1"]},"ck":{"X":["d","@"],"A":["d","@"],"X.V":"@"},"cl":{"L":["d"],"c":["d"],"p":["d"],"p.E":"d","L.E":"d"},"f":{"c":["1"]},"bH":{"m":[]},"Y":{"m":[]},"I":{"m":[]},"bd":{"m":[]},"bO":{"m":[]},"bi":{"m":[]},"c9":{"m":[]},"bh":{"m":[]},"bM":{"m":[]},"c4":{"m":[]},"bg":{"m":[]},"ct":{"a8":[]},"bz":{"cc":[]},"cr":{"cc":[]},"ch":{"cc":[]},"i3":{"f":["b"],"c":["b"]},"ip":{"f":["b"],"c":["b"]},"io":{"f":["b"],"c":["b"]},"i1":{"f":["b"],"c":["b"]},"il":{"f":["b"],"c":["b"]},"i2":{"f":["b"],"c":["b"]},"im":{"f":["b"],"c":["b"]},"hZ":{"f":["r"],"c":["r"]},"i_":{"f":["r"],"c":["r"]}}'))
A.iN(v.typeUniverse,JSON.parse('{"c3":1,"aY":1,"cb":1,"aB":1,"bB":2,"aT":2,"aU":1,"bV":1,"b4":1,"ay":1,"cs":1,"cu":2,"b6":2,"by":2,"bL":2,"bN":2}'))
var u={f:"\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\u03f6\x00\u0404\u03f4 \u03f4\u03f6\u01f6\u01f6\u03f6\u03fc\u01f4\u03ff\u03ff\u0584\u03ff\u03ff\u03ff\u03ff\u03ff\u03ff\u03ff\u03ff\u03ff\u03ff\u05d4\u01f4\x00\u01f4\x00\u0504\u05c4\u03ff\u03ff\u03ff\u03ff\u03ff\u03ff\u03ff\u03ff\u03ff\u03ff\u03ff\u03ff\u03ff\u03ff\u03ff\u03ff\u03ff\u03ff\u03ff\u03ff\u03ff\u03ff\u03ff\u03ff\u03ff\u03ff\u0400\x00\u0400\u0200\u03f7\u0200\u03ff\u03ff\u03ff\u03ff\u03ff\u03ff\u03ff\u03ff\u03ff\u03ff\u03ff\u03ff\u03ff\u03ff\u03ff\u03ff\u03ff\u03ff\u03ff\u03ff\u03ff\u03ff\u03ff\u03ff\u03ff\u03ff\u0200\u0200\u0200\u03f7\x00",c:"Error handler must accept one Object or one Object and a StackTrace as arguments, and return a value of the returned future's type",p:"M360-240q-33 0-56.5-23.5T280-320v-480q0-33 23.5-56.5T360-880h360q33 0 56.5 23.5T800-800v480q0 33-23.5 56.5T720-240H360Zm0-80h360v-480H360v480ZM200-80q-33 0-56.5-23.5T120-160v-560h80v560h440v80H200Zm160-240v-480 480Z"}
var t=(function rtii(){var s=A.bF
return{U:s("c<@>"),C:s("m"),Z:s("kC"),M:s("n<y>"),O:s("n<h>"),f:s("n<k>"),r:s("n<+item,matchPosition(y,C)>"),F:s("n<+isMatch,text(T,d)>"),s:s("n<d>"),W:s("n<aF>"),b:s("n<@>"),t:s("n<b>"),o:s("n<h?>"),c:s("n<~()>"),T:s("b_"),m:s("h"),g:s("a5"),p:s("E<@>"),j:s("f<@>"),a:s("A<d,@>"),V:s("aj<+item,matchPosition(y,C),y>"),l:s("az<h>"),P:s("t"),K:s("k"),L:s("kE"),e:s("+()"),d:s("fr"),k:s("a8"),N:s("d"),q:s("i"),_:s("Y"),A:s("ak"),h:s("aC<d,d>"),R:s("cc"),w:s("x<@>"),y:s("T"),i:s("r"),z:s("@"),v:s("@(k)"),Q:s("@(k,a8)"),S:s("b"),Y:s("S<t>?"),B:s("h?"),X:s("k?"),u:s("d?"),x:s("T?"),I:s("r?"),D:s("b?"),E:s("hj?"),H:s("hj"),n:s("~")}})();(function constants(){var s=hunkHelpers.makeConstList
B.G=J.bP.prototype
B.c=J.n.prototype
B.b=J.aZ.prototype
B.a=J.a4.prototype
B.H=J.a5.prototype
B.I=J.b2.prototype
B.q=A.bb.prototype
B.r=J.c5.prototype
B.j=J.ak.prototype
B.ar=new A.cz()
B.t=new A.cy()
B.n=function getTagFallback(o) {
  var s = Object.prototype.toString.call(o);
  return s.substring(8, s.length - 1);
}
B.u=function() {
  var toStringFunction = Object.prototype.toString;
  function getTag(o) {
    var s = toStringFunction.call(o);
    return s.substring(8, s.length - 1);
  }
  function getUnknownTag(object, tag) {
    if (/^HTML[A-Z].*Element$/.test(tag)) {
      var name = toStringFunction.call(object);
      if (name == "[object Object]") return null;
      return "HTMLElement";
    }
  }
  function getUnknownTagGenericBrowser(object, tag) {
    if (object instanceof HTMLElement) return "HTMLElement";
    return getUnknownTag(object, tag);
  }
  function prototypeForTag(tag) {
    if (typeof window == "undefined") return null;
    if (typeof window[tag] == "undefined") return null;
    var constructor = window[tag];
    if (typeof constructor != "function") return null;
    return constructor.prototype;
  }
  function discriminator(tag) { return null; }
  var isBrowser = typeof HTMLElement == "function";
  return {
    getTag: getTag,
    getUnknownTag: isBrowser ? getUnknownTagGenericBrowser : getUnknownTag,
    prototypeForTag: prototypeForTag,
    discriminator: discriminator };
}
B.z=function(getTagFallback) {
  return function(hooks) {
    if (typeof navigator != "object") return hooks;
    var userAgent = navigator.userAgent;
    if (typeof userAgent != "string") return hooks;
    if (userAgent.indexOf("DumpRenderTree") >= 0) return hooks;
    if (userAgent.indexOf("Chrome") >= 0) {
      function confirm(p) {
        return typeof window == "object" && window[p] && window[p].name == p;
      }
      if (confirm("Window") && confirm("HTMLElement")) return hooks;
    }
    hooks.getTag = getTagFallback;
  };
}
B.v=function(hooks) {
  if (typeof dartExperimentalFixupGetTag != "function") return hooks;
  hooks.getTag = dartExperimentalFixupGetTag(hooks.getTag);
}
B.y=function(hooks) {
  if (typeof navigator != "object") return hooks;
  var userAgent = navigator.userAgent;
  if (typeof userAgent != "string") return hooks;
  if (userAgent.indexOf("Firefox") == -1) return hooks;
  var getTag = hooks.getTag;
  var quickMap = {
    "BeforeUnloadEvent": "Event",
    "DataTransfer": "Clipboard",
    "GeoGeolocation": "Geolocation",
    "Location": "!Location",
    "WorkerMessageEvent": "MessageEvent",
    "XMLDocument": "!Document"};
  function getTagFirefox(o) {
    var tag = getTag(o);
    return quickMap[tag] || tag;
  }
  hooks.getTag = getTagFirefox;
}
B.x=function(hooks) {
  if (typeof navigator != "object") return hooks;
  var userAgent = navigator.userAgent;
  if (typeof userAgent != "string") return hooks;
  if (userAgent.indexOf("Trident/") == -1) return hooks;
  var getTag = hooks.getTag;
  var quickMap = {
    "BeforeUnloadEvent": "Event",
    "DataTransfer": "Clipboard",
    "HTMLDDElement": "HTMLElement",
    "HTMLDTElement": "HTMLElement",
    "HTMLPhraseElement": "HTMLElement",
    "Position": "Geoposition"
  };
  function getTagIE(o) {
    var tag = getTag(o);
    var newTag = quickMap[tag];
    if (newTag) return newTag;
    if (tag == "Object") {
      if (window.DataView && (o instanceof window.DataView)) return "DataView";
    }
    return tag;
  }
  function prototypeForTagIE(tag) {
    var constructor = window[tag];
    if (constructor == null) return null;
    return constructor.prototype;
  }
  hooks.getTag = getTagIE;
  hooks.prototypeForTag = prototypeForTagIE;
}
B.w=function(hooks) {
  var getTag = hooks.getTag;
  var prototypeForTag = hooks.prototypeForTag;
  function getTagFixed(o) {
    var tag = getTag(o);
    if (tag == "Document") {
      if (!!o.xmlVersion) return "!Document";
      return "!HTMLDocument";
    }
    return tag;
  }
  function prototypeForTagFixed(tag) {
    if (tag == "Document") return null;
    return prototypeForTag(tag);
  }
  hooks.getTag = getTagFixed;
  hooks.prototypeForTag = prototypeForTagFixed;
}
B.o=function(hooks) { return hooks; }

B.A=new A.cL()
B.B=new A.c4()
B.i=new A.cT()
B.e=new A.d0()
B.C=new A.d2()
B.d=new A.dy()
B.h=new A.ct()
B.D=new A.av(0)
B.E=new A.av(15e4)
B.F=new A.av(4e5)
B.J=new A.cM(null)
B.K=new A.o(0,"accessor")
B.L=new A.o(1,"constant")
B.W=new A.o(2,"constructor")
B.a_=new A.o(3,"class_")
B.a0=new A.o(4,"dynamic")
B.a1=new A.o(5,"enum_")
B.a2=new A.o(6,"extension")
B.a3=new A.o(7,"extensionType")
B.a4=new A.o(8,"function")
B.a5=new A.o(9,"library")
B.M=new A.o(10,"method")
B.N=new A.o(11,"mixin")
B.O=new A.o(12,"never")
B.P=new A.o(13,"package")
B.Q=new A.o(14,"parameter")
B.R=new A.o(15,"prefix")
B.S=new A.o(16,"property")
B.T=new A.o(17,"sdk")
B.U=new A.o(18,"topic")
B.V=new A.o(19,"topLevelConstant")
B.X=new A.o(20,"topLevelProperty")
B.Y=new A.o(21,"typedef")
B.Z=new A.o(22,"typeParameter")
B.p=s([B.K,B.L,B.W,B.a_,B.a0,B.a1,B.a2,B.a3,B.a4,B.a5,B.M,B.N,B.O,B.P,B.Q,B.R,B.S,B.T,B.U,B.V,B.X,B.Y,B.Z],A.bF("n<o>"))
B.a6=s([],t.F)
B.a8={}
B.a7=new A.aV(B.a8,[],A.bF("aV<d,d>"))
B.a9={input:0,textarea:1}
B.aa=new A.aW(B.a9,2,A.bF("aW<d>"))
B.ab=A.P("ky")
B.ac=A.P("kz")
B.ad=A.P("hZ")
B.ae=A.P("i_")
B.af=A.P("i1")
B.ag=A.P("i2")
B.ah=A.P("i3")
B.ai=A.P("k")
B.aj=A.P("il")
B.ak=A.P("im")
B.al=A.P("io")
B.am=A.P("ip")
B.an=new A.d1(!1)
B.k=new A.aG(0,"idle")
B.l=new A.aG(1,"loading")
B.m=new A.aG(2,"failed")
B.f=new A.aG(3,"loaded")
B.ao=new A.C(0,"isExactly")
B.ap=new A.C(1,"startsWith")
B.aq=new A.C(2,"contains")})();(function staticFields(){$.dm=null
$.ap=A.j([],t.f)
$.fn=null
$.fc=null
$.fb=null
$.hh=null
$.he=null
$.hm=null
$.e3=null
$.ef=null
$.f3=null
$.dx=A.j([],A.bF("n<f<k>?>"))
$.aJ=null
$.bD=null
$.bE=null
$.eU=!1
$.q=B.d
$.eK=null
$.aI=null
$.eY=10
$.aL=0
$.ac=A.eu(t.N,t.m)})();(function lazyInitializers(){var s=hunkHelpers.lazyFinal
s($,"kB","hq",()=>A.e6("_$dart_dartClosure"))
s($,"kA","ek",()=>A.e6("_$dart_dartClosure_dartJSInterop"))
s($,"kY","hH",()=>A.j([new J.bQ()],A.bF("n<bf>")))
s($,"kG","hr",()=>A.Z(A.cX({
toString:function(){return"$receiver$"}})))
s($,"kH","hs",()=>A.Z(A.cX({$method$:null,
toString:function(){return"$receiver$"}})))
s($,"kI","ht",()=>A.Z(A.cX(null)))
s($,"kJ","hu",()=>A.Z(function(){var $argumentsExpr$="$arguments$"
try{null.$method$($argumentsExpr$)}catch(r){return r.message}}()))
s($,"kM","hx",()=>A.Z(A.cX(void 0)))
s($,"kN","hy",()=>A.Z(function(){var $argumentsExpr$="$arguments$"
try{(void 0).$method$($argumentsExpr$)}catch(r){return r.message}}()))
s($,"kL","hw",()=>A.Z(A.fx(null)))
s($,"kK","hv",()=>A.Z(function(){try{null.$method$}catch(r){return r.message}}()))
s($,"kP","hA",()=>A.Z(A.fx(void 0)))
s($,"kO","hz",()=>A.Z(function(){try{(void 0).$method$}catch(r){return r.message}}()))
s($,"kQ","f6",()=>A.iu())
s($,"kW","hG",()=>A.id(4096))
s($,"kU","hE",()=>new A.dO().$0())
s($,"kV","hF",()=>new A.dN().$0())
s($,"kR","hB",()=>A.ic(A.jp(A.j([-2,-2,-2,-2,-2,-2,-2,-2,-2,-2,-2,-2,-2,-2,-2,-2,-2,-2,-2,-2,-2,-2,-2,-2,-2,-2,-2,-2,-2,-2,-2,-2,-2,-2,-2,-2,-2,-1,-2,-2,-2,-2,-2,62,-2,62,-2,63,52,53,54,55,56,57,58,59,60,61,-2,-2,-2,-1,-2,-2,-2,0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,-2,-2,-2,-2,63,-2,26,27,28,29,30,31,32,33,34,35,36,37,38,39,40,41,42,43,44,45,46,47,48,49,50,51,-2,-2,-2,-2,-2],t.t))))
s($,"kS","hC",()=>A.fs("^[\\-\\.0-9A-Z_a-z~]*$",!0))
s($,"kT","hD",()=>typeof URLSearchParams=="function")
s($,"kX","el",()=>A.hk(B.ai))})();(function nativeSupport(){!function(){var s=function(a){var m={}
m[a]=1
return Object.keys(hunkHelpers.convertToFastObject(m))[0]}
v.getIsolateTag=function(a){return s("___dart_"+a+v.isolateTag)}
var r="___dart_isolate_tags_"
var q=Object[r]||(Object[r]=Object.create(null))
var p="_ZxYxX"
for(var o=0;;o++){var n=s(p+"_"+o+"_")
if(!(n in q)){q[n]=1
v.isolateTag=n
break}}v.dispatchPropertyName=v.getIsolateTag("dispatch_record")}()
hunkHelpers.setOrUpdateInterceptorsByTag({ArrayBuffer:A.ax,SharedArrayBuffer:A.ax,ArrayBufferView:A.b9,DataView:A.bW,Float32Array:A.bX,Float64Array:A.bY,Int16Array:A.bZ,Int32Array:A.c_,Int8Array:A.c0,Uint16Array:A.c1,Uint32Array:A.c2,Uint8ClampedArray:A.ba,CanvasPixelArray:A.ba,Uint8Array:A.bb})
hunkHelpers.setOrUpdateLeafTags({ArrayBuffer:true,SharedArrayBuffer:true,ArrayBufferView:false,DataView:true,Float32Array:true,Float64Array:true,Int16Array:true,Int32Array:true,Int8Array:true,Uint16Array:true,Uint32Array:true,Uint8ClampedArray:true,CanvasPixelArray:true,Uint8Array:false})
A.ay.$nativeSuperclassTag="ArrayBufferView"
A.bn.$nativeSuperclassTag="ArrayBufferView"
A.bo.$nativeSuperclassTag="ArrayBufferView"
A.b7.$nativeSuperclassTag="ArrayBufferView"
A.bp.$nativeSuperclassTag="ArrayBufferView"
A.bq.$nativeSuperclassTag="ArrayBufferView"
A.b8.$nativeSuperclassTag="ArrayBufferView"})()
Function.prototype.$0=function(){return this()}
Function.prototype.$1=function(a){return this(a)}
Function.prototype.$2=function(a,b){return this(a,b)}
Function.prototype.$3=function(a,b,c){return this(a,b,c)}
Function.prototype.$4=function(a,b,c,d){return this(a,b,c,d)}
Function.prototype.$1$0=function(){return this()}
Function.prototype.$1$1=function(a){return this(a)}
convertAllToFastObject(w)
convertToFastObject($);(function(a){if(typeof document==="undefined"){a(null)
return}if(typeof document.currentScript!="undefined"){a(document.currentScript)
return}var s=document.scripts
function onLoad(b){for(var q=0;q<s.length;++q){s[q].removeEventListener("load",onLoad,false)}a(b.target)}for(var r=0;r<s.length;++r){s[r].addEventListener("load",onLoad,false)}})(function(a){v.currentScript=a
var s=A.kp
if(typeof dartMainRunner==="function"){dartMainRunner(s,[])}else{s([])}})})()
//# sourceMappingURL=docs.dart.js.map
