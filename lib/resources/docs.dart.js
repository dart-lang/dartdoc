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
if(a[b]!==s){A.jU(b)}a[b]=r}var q=a[b]
a[c]=function(){return q}
return q}}function makeConstList(a,b){if(b!=null)A.j(a,b)
a.$flags=7
return a}function convertToFastObject(a){function t(){}t.prototype=a
new t()
return a}function convertAllToFastObject(a){for(var s=0;s<a.length;++s){convertToFastObject(a[s])}}var y=0
function instanceTearOffGetter(a,b){var s=null
return a?function(c){if(s===null)s=A.eu(b)
return new s(c,this)}:function(){if(s===null)s=A.eu(b)
return new s(this,null)}}function staticTearOffGetter(a){var s=null
return function(){if(s===null)s=A.eu(a).prototype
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
ez(a,b,c,d){return{i:a,p:b,e:c,x:d}},
ew(a){var s,r,q,p,o,n="_$dart_js",m=a[v.dispatchPropertyName]
if(m==null)if($.ex==null){A.jJ()
m=a[v.dispatchPropertyName]}if(m!=null){s=m.p
if(!1===s)return m.i
if(!0===s)return a
r=Object.getPrototypeOf(a)
if(s===r)return m.i
if(m.e===r)throw A.a(A.eZ("Return interceptor for "+A.k(s(a,m))))}q=a.constructor
if(q==null)p=null
else{o=$.db
if(o==null)o=$.db=A.dJ(n)
p=q[o]}if(p!=null)return p
p=A.jO(a)
if(p!=null)return p
if(typeof a=="function")return B.A
s=Object.getPrototypeOf(a)
if(s==null)return B.n
if(s===Object.prototype)return B.n
if(typeof q=="function"){o=$.db
if(o==null)o=$.db=A.dJ(n)
Object.defineProperty(q,o,{value:B.i,enumerable:false,writable:true,configurable:true})
return B.i}return B.i},
hB(a,b){if(a<0||a>4294967295)throw A.a(A.D(a,0,4294967295,"length",null))
return J.hD(new Array(a),b)},
hC(a,b){if(a<0)throw A.a(A.M("Length must be a non-negative integer: "+a,null))
return A.j(new Array(a),b.j("o<0>"))},
hD(a,b){var s=A.j(a,b.j("o<0>"))
s.$flags=1
return s},
hE(a,b){return J.hd(a,b)},
ak(a){if(typeof a=="number"){if(Math.floor(a)==a)return J.aP.prototype
return J.bH.prototype}if(typeof a=="string")return J.ab.prototype
if(a==null)return J.aQ.prototype
if(typeof a=="boolean")return J.bG.prototype
if(Array.isArray(a))return J.o.prototype
if(typeof a!="object"){if(typeof a=="function")return J.a_.prototype
if(typeof a=="symbol")return J.aU.prototype
if(typeof a=="bigint")return J.aS.prototype
return a}if(a instanceof A.i)return a
return J.ew(a)},
ck(a){if(typeof a=="string")return J.ab.prototype
if(a==null)return a
if(Array.isArray(a))return J.o.prototype
if(typeof a!="object"){if(typeof a=="function")return J.a_.prototype
if(typeof a=="symbol")return J.aU.prototype
if(typeof a=="bigint")return J.aS.prototype
return a}if(a instanceof A.i)return a
return J.ew(a)},
dI(a){if(a==null)return a
if(Array.isArray(a))return J.o.prototype
if(typeof a!="object"){if(typeof a=="function")return J.a_.prototype
if(typeof a=="symbol")return J.aU.prototype
if(typeof a=="bigint")return J.aS.prototype
return a}if(a instanceof A.i)return a
return J.ew(a)},
jC(a){if(typeof a=="number")return J.aR.prototype
if(typeof a=="string")return J.ab.prototype
if(a==null)return a
if(!(a instanceof A.i))return J.au.prototype
return a},
G(a,b){if(a==null)return b==null
if(typeof a!="object")return b!=null&&a===b
return J.ak(a).E(a,b)},
ha(a,b){if(typeof b==="number")if(Array.isArray(a)||typeof a=="string"||A.fL(a,a[v.dispatchPropertyName]))if(b>>>0===b&&b<a.length)return a[b]
return J.ck(a).k(a,b)},
hb(a,b,c){if(typeof b==="number")if((Array.isArray(a)||A.fL(a,a[v.dispatchPropertyName]))&&!(a.$flags&2)&&b>>>0===b&&b<a.length)return a[b]=c
return J.dI(a).q(a,b,c)},
hc(a,b){return J.dI(a).V(a,b)},
hd(a,b){return J.jC(a).aI(a,b)},
he(a,b){return J.ck(a).M(a,b)},
eB(a,b){return J.dI(a).D(a,b)},
W(a){return J.ak(a).gp(a)},
aH(a){return J.dI(a).gA(a)},
cn(a){return J.ck(a).gl(a)},
hf(a){return J.ak(a).gt(a)},
ao(a){return J.ak(a).h(a)},
bE:function bE(){},
bG:function bG(){},
aQ:function aQ(){},
aT:function aT(){},
a0:function a0(){},
bU:function bU(){},
au:function au(){},
a_:function a_(){},
aS:function aS(){},
aU:function aU(){},
o:function o(a){this.$ti=a},
bF:function bF(){},
cA:function cA(a){this.$ti=a},
X:function X(a,b,c){var _=this
_.a=a
_.b=b
_.c=0
_.d=null
_.$ti=c},
aR:function aR(){},
aP:function aP(){},
bH:function bH(){},
ab:function ab(){}},A={e3:function e3(){},
hi(a,b,c){if(t.U.b(a))return new A.bb(a,b.j("@<0>").C(c).j("bb<1,2>"))
return new A.a9(a,b.j("@<0>").C(c).j("a9<1,2>"))},
eL(a){return new A.bJ("Field '"+a+"' has been assigned during initialization.")},
dK(a){var s,r=a^48
if(r<=9)return r
s=a|32
if(97<=s&&s<=102)return s-87
return-1},
a3(a,b){a=a+b&536870911
a=a+((a&524287)<<10)&536870911
return a^a>>>6},
ea(a){a=a+((a&67108863)<<3)&536870911
a^=a>>>11
return a+((a&16383)<<15)&536870911},
et(a,b,c){return a},
ey(a){var s,r
for(s=$.ai.length,r=0;r<s;++r)if(a===$.ai[r])return!0
return!1},
hx(){return new A.b7("No element")},
a4:function a4(){},
by:function by(a,b){this.a=a
this.$ti=b},
a9:function a9(a,b){this.a=a
this.$ti=b},
bb:function bb(a,b){this.a=a
this.$ti=b},
ba:function ba(){},
P:function P(a,b){this.a=a
this.$ti=b},
bJ:function bJ(a){this.a=a},
bz:function bz(a){this.a=a},
cI:function cI(){},
c:function c(){},
I:function I(){},
aq:function aq(a,b,c){var _=this
_.a=a
_.b=b
_.c=0
_.d=null
_.$ti=c},
ae:function ae(a,b,c){this.a=a
this.b=b
this.$ti=c},
aO:function aO(){},
c_:function c_(){},
av:function av(){},
bq:function bq(){},
ho(){throw A.a(A.c0("Cannot modify unmodifiable Map"))},
fS(a){var s=A.fR(a)
if(s!=null)return s
return"minified:"+a},
fL(a,b){var s
if(b!=null){s=b.x
if(s!=null)return s}return t.p.b(a)},
k(a){var s
if(typeof a=="string")return a
if(typeof a=="number"){if(a!==0)return""+a}else if(!0===a)return"true"
else if(!1===a)return"false"
else if(a==null)return"null"
s=J.ao(a)
return s},
bV(a){var s,r=$.eP
if(r==null)r=$.eP=Symbol("identityHashCode")
s=a[r]
if(s==null){s=Math.random()*0x3fffffff|0
a[r]=s}return s},
hK(a){var s,r=$.eQ
if(r==null)r=$.eQ=new WeakMap()
s=r.get(a)
if(s==null){if(typeof a!="object"&&typeof a!="function")return 0
s=Math.random()*0x3fffffff|0
r.set(a,s)}return s},
eR(a,b){var s,r=/^\s*[+-]?((0x[a-f0-9]+)|(\d+)|([a-z0-9]+))\s*$/i.exec(a)
if(r==null)return null
s=r[3]
if(s!=null)return parseInt(a,10)
if(r[2]!=null)return parseInt(a,16)
return null},
bW(a){var s,r,q,p
if(a instanceof A.i)return A.E(A.al(a),null)
s=J.ak(a)
if(s===B.z||s===B.B||t.o.b(a)){r=B.j(a)
if(r!=="Object"&&r!=="")return r
q=a.constructor
if(typeof q=="function"){p=q.name
if(typeof p=="string"&&p!=="Object"&&p!=="")return p}}return A.E(A.al(a),null)},
eS(a){var s,r,q
if(a==null||typeof a=="number"||A.ep(a))return J.ao(a)
if(typeof a=="string")return JSON.stringify(a)
if(a instanceof A.aa)return a.h(0)
if(a instanceof A.bg)return a.aG(!0)
s=$.h9()
for(r=0;r<1;++r){q=s[r].bX(a)
if(q!=null)return q}return"Instance of '"+A.bW(a)+"'"},
hL(a,b,c){var s,r,q,p
if(c<=500&&b===0&&c===a.length)return String.fromCharCode.apply(null,a)
for(s=b,r="";s<c;s=q){q=s+500
p=q<c?q:c
r+=String.fromCharCode.apply(null,a.subarray(s,p))}return r},
a1(a){var s
if(0<=a){if(a<=65535)return String.fromCharCode(a)
if(a<=1114111){s=a-65536
return String.fromCharCode((B.b.a9(s,10)|55296)>>>0,s&1023|56320)}}throw A.a(A.D(a,0,1114111,null,null))},
hJ(a){var s=a.$thrownJsError
if(s==null)return null
return A.bu(s)},
hM(a,b){var s
if(a.$thrownJsError==null){s=new Error()
A.u(a,s)
a.$thrownJsError=s
s.stack=""}},
ev(a,b){var s,r="index"
if(!A.fx(b))return new A.H(!0,b,r,null)
s=J.cn(a)
if(b<0||b>=s)return A.e1(b,s,a,r)
return new A.b3(null,null,!0,b,r,"Value not in range")},
jz(a,b,c){if(a>c)return A.D(a,0,c,"start",null)
if(b!=null)if(b<a||b>c)return A.D(b,a,c,"end",null)
return new A.H(!0,b,"end",null)},
jt(a){return new A.H(!0,a,null,null)},
a(a){return A.u(a,new Error())},
u(a,b){var s
if(a==null)a=new A.R()
b.dartException=a
s=A.jV
if("defineProperty" in Object){Object.defineProperty(b,"message",{get:s})
b.name=""}else b.toString=s
return b},
jV(){return J.ao(this.dartException)},
an(a,b){throw A.u(a,b==null?new Error():b)},
K(a,b,c){var s
if(b==null)b=0
if(c==null)c=0
s=Error()
A.an(A.iQ(a,b,c),s)},
iQ(a,b,c){var s,r,q,p,o,n,m,l,k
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
return new A.b8("'"+s+"': Cannot "+o+" "+l+k+n)},
cl(a){throw A.a(A.ap(a))},
S(a){var s,r,q,p,o,n
a=A.fQ(a.replace(String({}),"$receiver$"))
s=a.match(/\\\$[a-zA-Z]+\\\$/g)
if(s==null)s=A.j([],t.s)
r=s.indexOf("\\$arguments\\$")
q=s.indexOf("\\$argumentsExpr\\$")
p=s.indexOf("\\$expr\\$")
o=s.indexOf("\\$method\\$")
n=s.indexOf("\\$receiver\\$")
return new A.cL(a.replace(new RegExp("\\\\\\$arguments\\\\\\$","g"),"((?:x|[^x])*)").replace(new RegExp("\\\\\\$argumentsExpr\\\\\\$","g"),"((?:x|[^x])*)").replace(new RegExp("\\\\\\$expr\\\\\\$","g"),"((?:x|[^x])*)").replace(new RegExp("\\\\\\$method\\\\\\$","g"),"((?:x|[^x])*)").replace(new RegExp("\\\\\\$receiver\\\\\\$","g"),"((?:x|[^x])*)"),r,q,p,o,n)},
cM(a){return function($expr$){var $argumentsExpr$="$arguments$"
try{$expr$.$method$($argumentsExpr$)}catch(s){return s.message}}(a)},
eY(a){return function($expr$){try{$expr$.$method$}catch(s){return s.message}}(a)},
e4(a,b){var s=b==null,r=s?null:b.method
return new A.bI(a,r,s?null:b.receiver)},
aG(a){if(a==null)return new A.cG(a)
if(a instanceof A.aN)return A.a8(a,a.a)
if(typeof a!=="object")return a
if("dartException" in a)return A.a8(a,a.dartException)
return A.js(a)},
a8(a,b){if(t.Q.b(b))if(b.$thrownJsError==null)b.$thrownJsError=a
return b},
js(a){var s,r,q,p,o,n,m,l,k,j,i,h,g
if(!("message" in a))return a
s=a.message
if("number" in a&&typeof a.number=="number"){r=a.number
q=r&65535
if((B.b.a9(r,16)&8191)===10)switch(q){case 438:return A.a8(a,A.e4(A.k(s)+" (Error "+q+")",null))
case 445:case 5007:A.k(s)
return A.a8(a,new A.b2())}}if(a instanceof TypeError){p=$.fU()
o=$.fV()
n=$.fW()
m=$.fX()
l=$.h_()
k=$.h0()
j=$.fZ()
$.fY()
i=$.h2()
h=$.h1()
g=p.B(s)
if(g!=null)return A.a8(a,A.e4(s,g))
else{g=o.B(s)
if(g!=null){g.method="call"
return A.a8(a,A.e4(s,g))}else if(n.B(s)!=null||m.B(s)!=null||l.B(s)!=null||k.B(s)!=null||j.B(s)!=null||m.B(s)!=null||i.B(s)!=null||h.B(s)!=null)return A.a8(a,new A.b2())}return A.a8(a,new A.bZ(typeof s=="string"?s:""))}if(a instanceof RangeError){if(typeof s=="string"&&s.indexOf("call stack")!==-1)return new A.b6()
s=function(b){try{return String(b)}catch(f){}return null}(a)
return A.a8(a,new A.H(!1,null,null,typeof s=="string"?s.replace(/^RangeError:\s*/,""):s))}if(typeof InternalError=="function"&&a instanceof InternalError)if(typeof s=="string"&&s==="too much recursion")return new A.b6()
return a},
bu(a){var s
if(a instanceof A.aN)return a.b
if(a==null)return new A.bh(a)
s=a.$cachedTrace
if(s!=null)return s
s=new A.bh(a)
if(typeof a==="object")a.$cachedTrace=s
return s},
fN(a){if(a==null)return J.W(a)
if(typeof a=="object")return A.bV(a)
return J.W(a)},
jB(a,b){var s,r,q,p=a.length
for(s=0;s<p;s=q){r=s+1
q=r+1
b.q(0,a[s],a[r])}return b},
j2(a,b,c,d,e,f){switch(b){case 0:return a.$0()
case 1:return a.$1(c)
case 2:return a.$2(c,d)
case 3:return a.$3(c,d,e)
case 4:return a.$4(c,d,e,f)}throw A.a(new A.d0("Unsupported number of arguments for wrapped closure"))},
aE(a,b){var s=a.$identity
if(!!s)return s
s=A.jx(a,b)
a.$identity=s
return s},
jx(a,b){var s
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
return function(c,d,e){return function(f,g,h,i){return e(c,d,f,g,h,i)}}(a,b,A.j2)},
hn(a2){var s,r,q,p,o,n,m,l,k,j,i=a2.co,h=a2.iS,g=a2.iI,f=a2.nDA,e=a2.aI,d=a2.fs,c=a2.cs,b=d[0],a=c[0],a0=i[b],a1=a2.fT
a1.toString
s=h?Object.create(new A.cJ().constructor.prototype):Object.create(new A.aI(null,null).constructor.prototype)
s.$initialize=s.constructor
r=h?function static_tear_off(){this.$initialize()}:function tear_off(a3,a4){this.$initialize(a3,a4)}
s.constructor=r
r.prototype=s
s.$_name=b
s.$_target=a0
q=!h
if(q)p=A.eI(b,a0,g,f)
else{s.$static_name=b
p=a0}s.$S=A.hj(a1,h,g)
s[a]=p
for(o=p,n=1;n<d.length;++n){m=d[n]
if(typeof m=="string"){l=i[m]
k=m
m=l}else k=""
j=c[n]
if(j!=null){if(q)m=A.eI(k,m,g,f)
s[j]=m}if(n===e)o=m}s.$C=o
s.$R=a2.rC
s.$D=a2.dV
return r},
hj(a,b,c){if(typeof a=="number")return a
if(typeof a=="string"){if(b)throw A.a("Cannot compute signature for static tearoff.")
return function(d,e){return function(){return e(this,d)}}(a,A.hg)}throw A.a("Error in functionType of tearoff")},
hk(a,b,c,d){var s=A.eH
switch(b?-1:a){case 0:return function(e,f){return function(){return f(this)[e]()}}(c,s)
case 1:return function(e,f){return function(g){return f(this)[e](g)}}(c,s)
case 2:return function(e,f){return function(g,h){return f(this)[e](g,h)}}(c,s)
case 3:return function(e,f){return function(g,h,i){return f(this)[e](g,h,i)}}(c,s)
case 4:return function(e,f){return function(g,h,i,j){return f(this)[e](g,h,i,j)}}(c,s)
case 5:return function(e,f){return function(g,h,i,j,k){return f(this)[e](g,h,i,j,k)}}(c,s)
default:return function(e,f){return function(){return e.apply(f(this),arguments)}}(d,s)}},
eI(a,b,c,d){if(c)return A.hm(a,b,d)
return A.hk(b.length,d,a,b)},
hl(a,b,c,d){var s=A.eH,r=A.hh
switch(b?-1:a){case 0:throw A.a(new A.bX("Intercepted function with no arguments."))
case 1:return function(e,f,g){return function(){return f(this)[e](g(this))}}(c,r,s)
case 2:return function(e,f,g){return function(h){return f(this)[e](g(this),h)}}(c,r,s)
case 3:return function(e,f,g){return function(h,i){return f(this)[e](g(this),h,i)}}(c,r,s)
case 4:return function(e,f,g){return function(h,i,j){return f(this)[e](g(this),h,i,j)}}(c,r,s)
case 5:return function(e,f,g){return function(h,i,j,k){return f(this)[e](g(this),h,i,j,k)}}(c,r,s)
case 6:return function(e,f,g){return function(h,i,j,k,l){return f(this)[e](g(this),h,i,j,k,l)}}(c,r,s)
default:return function(e,f,g){return function(){var q=[g(this)]
Array.prototype.push.apply(q,arguments)
return e.apply(f(this),q)}}(d,r,s)}},
hm(a,b,c){var s,r
if($.eF==null)$.eF=A.eE("interceptor")
if($.eG==null)$.eG=A.eE("receiver")
s=b.length
r=A.hl(s,c,a,b)
return r},
eu(a){return A.hn(a)},
hg(a,b){return A.bm(v.typeUniverse,A.al(a.a),b)},
eH(a){return a.a},
hh(a){return a.b},
eE(a){var s,r,q,p=new A.aI("receiver","interceptor"),o=Object.getOwnPropertyNames(p)
o.$flags=1
s=o
for(o=s.length,r=0;r<o;++r){q=s[r]
if(p[q]===a)return q}throw A.a(A.M("Field name "+a+" not found.",null))},
dJ(a){return v.getIsolateTag(a)},
jO(a){var s,r,q,p,o,n=$.fK.$1(a),m=$.dH[n]
if(m!=null){Object.defineProperty(a,v.dispatchPropertyName,{value:m,enumerable:false,writable:true,configurable:true})
return m.i}s=$.dU[n]
if(s!=null)return s
r=v.interceptorsByTag[n]
if(r==null){q=$.fH.$2(a,n)
if(q!=null){m=$.dH[q]
if(m!=null){Object.defineProperty(a,v.dispatchPropertyName,{value:m,enumerable:false,writable:true,configurable:true})
return m.i}s=$.dU[q]
if(s!=null)return s
r=v.interceptorsByTag[q]
n=q}}if(r==null)return null
s=r.prototype
p=n[0]
if(p==="!"){m=A.dV(s)
$.dH[n]=m
Object.defineProperty(a,v.dispatchPropertyName,{value:m,enumerable:false,writable:true,configurable:true})
return m.i}if(p==="~"){$.dU[n]=s
return s}if(p==="-"){o=A.dV(s)
Object.defineProperty(Object.getPrototypeOf(a),v.dispatchPropertyName,{value:o,enumerable:false,writable:true,configurable:true})
return o.i}if(p==="+")return A.fO(a,s)
if(p==="*")throw A.a(A.eZ(n))
if(v.leafTags[n]===true){o=A.dV(s)
Object.defineProperty(Object.getPrototypeOf(a),v.dispatchPropertyName,{value:o,enumerable:false,writable:true,configurable:true})
return o.i}else return A.fO(a,s)},
fO(a,b){var s=Object.getPrototypeOf(a)
Object.defineProperty(s,v.dispatchPropertyName,{value:J.ez(b,s,null,null),enumerable:false,writable:true,configurable:true})
return b},
dV(a){return J.ez(a,!1,null,!!a.$iC)},
jQ(a,b,c){var s=b.prototype
if(v.leafTags[a]===true)return A.dV(s)
else return J.ez(s,c,null,null)},
jJ(){if(!0===$.ex)return
$.ex=!0
A.jK()},
jK(){var s,r,q,p,o,n,m,l
$.dH=Object.create(null)
$.dU=Object.create(null)
A.jI()
s=v.interceptorsByTag
r=Object.getOwnPropertyNames(s)
if(typeof window!="undefined"){window
q=function(){}
for(p=0;p<r.length;++p){o=r[p]
n=$.fP.$1(o)
if(n!=null){m=A.jQ(o,s[o],n)
if(m!=null){Object.defineProperty(n,v.dispatchPropertyName,{value:m,enumerable:false,writable:true,configurable:true})
q.prototype=n}}}}for(p=0;p<r.length;++p){o=r[p]
if(/^[A-Za-z_]/.test(o)){l=s[o]
s["!"+o]=l
s["~"+o]=l
s["-"+o]=l
s["+"+o]=l
s["*"+o]=l}}},
jI(){var s,r,q,p,o,n,m=B.p()
m=A.aC(B.q,A.aC(B.r,A.aC(B.k,A.aC(B.k,A.aC(B.t,A.aC(B.u,A.aC(B.v(B.j),m)))))))
if(typeof dartNativeDispatchHooksTransformer!="undefined"){s=dartNativeDispatchHooksTransformer
if(typeof s=="function")s=[s]
if(Array.isArray(s))for(r=0;r<s.length;++r){q=s[r]
if(typeof q=="function")m=q(m)||m}}p=m.getTag
o=m.getUnknownTag
n=m.prototypeForTag
$.fK=new A.dL(p)
$.fH=new A.dM(o)
$.fP=new A.dN(n)},
aC(a,b){return a(b)||b},
jy(a,b){var s=b.length,r=v.rttc[""+s+";"+a]
if(r==null)return null
if(s===0)return r
if(s===r.length)return r.apply(null,b)
return r(b)},
eK(a,b,c,d,e,f){var s=b?"m":"",r=c?"":"i",q=d?"u":"",p=e?"s":"",o=function(g,h){try{return new RegExp(g,h)}catch(n){return n}}(a,s+r+q+p+f)
if(o instanceof RegExp)return o
throw A.a(A.y("Illegal RegExp pattern ("+String(o)+")",a,null))},
jT(a,b,c){var s=a.indexOf(b,c)
return s>=0},
fQ(a){if(/[[\]{}()*+?.\\^$|]/.test(a))return a.replace(/[[\]{}()*+?.\\^$|]/g,"\\$&")
return a},
ag:function ag(a,b){this.a=a
this.b=b},
cf:function cf(a,b){this.a=a
this.b=b},
aJ:function aJ(){},
aL:function aL(a,b,c){this.a=a
this.b=b
this.$ti=c},
cc:function cc(a,b,c){var _=this
_.a=a
_.b=b
_.c=0
_.d=null
_.$ti=c},
aK:function aK(){},
aM:function aM(a,b,c){this.a=a
this.b=b
this.$ti=c},
b5:function b5(){},
cL:function cL(a,b,c,d,e,f){var _=this
_.a=a
_.b=b
_.c=c
_.d=d
_.e=e
_.f=f},
b2:function b2(){},
bI:function bI(a,b,c){this.a=a
this.b=b
this.c=c},
bZ:function bZ(a){this.a=a},
cG:function cG(a){this.a=a},
aN:function aN(a,b){this.a=a
this.b=b},
bh:function bh(a){this.a=a
this.b=null},
aa:function aa(){},
cq:function cq(){},
cr:function cr(){},
cK:function cK(){},
cJ:function cJ(){},
aI:function aI(a,b){this.a=a
this.b=b},
bX:function bX(a){this.a=a},
ac:function ac(a){var _=this
_.a=0
_.f=_.e=_.d=_.c=_.b=null
_.r=0
_.$ti=a},
cD:function cD(a,b){this.a=a
this.b=b
this.c=null},
ad:function ad(a,b){this.a=a
this.$ti=b},
bK:function bK(a,b,c){var _=this
_.a=a
_.b=b
_.c=c
_.d=null},
aW:function aW(a,b){this.a=a
this.$ti=b},
aV:function aV(a,b,c){var _=this
_.a=a
_.b=b
_.c=c
_.d=null},
dL:function dL(a){this.a=a},
dM:function dM(a){this.a=a},
dN:function dN(a){this.a=a},
bg:function bg(){},
ce:function ce(){},
cz:function cz(a,b){var _=this
_.a=a
_.b=b
_.e=_.d=_.c=null},
cd:function cd(a){this.b=a},
cV:function cV(a,b,c){var _=this
_.a=a
_.b=b
_.c=c
_.d=null},
iR(a){return a},
hG(a){return new Int8Array(a)},
hH(a){return new Uint8Array(a)},
T(a,b,c){if(a>>>0!==a||a>=c)throw A.a(A.ev(b,a))},
iO(a,b,c){var s
if(!(a>>>0!==a))if(b==null)s=a>c
else s=b>>>0!==b||a>b||b>c
else s=!0
if(s)throw A.a(A.jz(a,b,c))
if(b==null)return c
return b},
ar:function ar(){},
b_:function b_(){},
bL:function bL(){},
as:function as(){},
aY:function aY(){},
aZ:function aZ(){},
bM:function bM(){},
bN:function bN(){},
bO:function bO(){},
bP:function bP(){},
bQ:function bQ(){},
bR:function bR(){},
bS:function bS(){},
b0:function b0(){},
b1:function b1(){},
bc:function bc(){},
bd:function bd(){},
be:function be(){},
bf:function bf(){},
e8(a,b){var s=b.c
return s==null?b.c=A.bk(a,"Y",[b.x]):s},
eV(a){var s=a.w
if(s===6||s===7)return A.eV(a.x)
return s===11||s===12},
hN(a){return a.as},
bt(a){return A.dm(v.typeUniverse,a,!1)},
ah(a1,a2,a3,a4){var s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,c,b,a,a0=a2.w
switch(a0){case 5:case 1:case 2:case 3:case 4:return a2
case 6:s=a2.x
r=A.ah(a1,s,a3,a4)
if(r===s)return a2
return A.f8(a1,r,!0)
case 7:s=a2.x
r=A.ah(a1,s,a3,a4)
if(r===s)return a2
return A.f7(a1,r,!0)
case 8:q=a2.y
p=A.aB(a1,q,a3,a4)
if(p===q)return a2
return A.bk(a1,a2.x,p)
case 9:o=a2.x
n=A.ah(a1,o,a3,a4)
m=a2.y
l=A.aB(a1,m,a3,a4)
if(n===o&&l===m)return a2
return A.ed(a1,n,l)
case 10:k=a2.x
j=a2.y
i=A.aB(a1,j,a3,a4)
if(i===j)return a2
return A.f9(a1,k,i)
case 11:h=a2.x
g=A.ah(a1,h,a3,a4)
f=a2.y
e=A.jp(a1,f,a3,a4)
if(g===h&&e===f)return a2
return A.f6(a1,g,e)
case 12:d=a2.y
a4+=d.length
c=A.aB(a1,d,a3,a4)
o=a2.x
n=A.ah(a1,o,a3,a4)
if(c===d&&n===o)return a2
return A.ee(a1,n,c,!0)
case 13:b=a2.x
if(b<a4)return a2
a=a3[b-a4]
if(a==null)return a2
return a
default:throw A.a(A.bx("Attempted to substitute unexpected RTI kind "+a0))}},
aB(a,b,c,d){var s,r,q,p,o=b.length,n=A.dv(o)
for(s=!1,r=0;r<o;++r){q=b[r]
p=A.ah(a,q,c,d)
if(p!==q)s=!0
n[r]=p}return s?n:b},
jq(a,b,c,d){var s,r,q,p,o,n,m=b.length,l=A.dv(m)
for(s=!1,r=0;r<m;r+=3){q=b[r]
p=b[r+1]
o=b[r+2]
n=A.ah(a,o,c,d)
if(n!==o)s=!0
l.splice(r,3,q,p,n)}return s?l:b},
jp(a,b,c,d){var s,r=b.a,q=A.aB(a,r,c,d),p=b.b,o=A.aB(a,p,c,d),n=b.c,m=A.jq(a,n,c,d)
if(q===r&&o===p&&m===n)return b
s=new A.c9()
s.a=q
s.b=o
s.c=m
return s},
j(a,b){a[v.arrayRti]=b
return a},
fJ(a){var s=a.$S
if(s!=null){if(typeof s=="number")return A.jE(s)
return a.$S()}return null},
jL(a,b){var s
if(A.eV(b))if(a instanceof A.aa){s=A.fJ(a)
if(s!=null)return s}return A.al(a)},
al(a){if(a instanceof A.i)return A.V(a)
if(Array.isArray(a))return A.a6(a)
return A.eo(J.ak(a))},
a6(a){var s=a[v.arrayRti],r=t.b
if(s==null)return r
if(s.constructor!==r.constructor)return r
return s},
V(a){var s=a.$ti
return s!=null?s:A.eo(a)},
eo(a){var s=a.constructor,r=s.$ccache
if(r!=null)return r
return A.j_(a,s)},
j_(a,b){var s=a instanceof A.aa?Object.getPrototypeOf(Object.getPrototypeOf(a)).constructor:b,r=A.ii(v.typeUniverse,s.name)
b.$ccache=r
return r},
jE(a){var s,r=v.types,q=r[a]
if(typeof q=="string"){s=A.dm(v.typeUniverse,q,!1)
r[a]=s
return s}return q},
jD(a){return A.aj(A.V(a))},
er(a){var s
if(a instanceof A.bg)return A.jA(a.$r,a.au())
s=a instanceof A.aa?A.fJ(a):null
if(s!=null)return s
if(t.k.b(a))return J.hf(a).a
if(Array.isArray(a))return A.a6(a)
return A.al(a)},
aj(a){var s=a.r
return s==null?a.r=new A.dl(a):s},
jA(a,b){var s,r,q=b,p=q.length
if(p===0)return t.e
s=A.bm(v.typeUniverse,A.er(q[0]),"@<0>")
for(r=1;r<p;++r)s=A.fb(v.typeUniverse,s,A.er(q[r]))
return A.bm(v.typeUniverse,s,a)},
L(a){return A.aj(A.dm(v.typeUniverse,a,!1))},
iZ(a){var s=this
s.b=A.jn(s)
return s.b(a)},
jn(a){var s,r,q,p
if(a===t.K)return A.j8
if(A.am(a))return A.jc
s=a.w
if(s===6)return A.iV
if(s===1)return A.fz
if(s===7)return A.j3
r=A.jm(a)
if(r!=null)return r
if(s===8){q=a.x
if(a.y.every(A.am)){a.f="$i"+q
if(q==="f")return A.j6
if(a===t.m)return A.j5
return A.jb}}else if(s===10){p=A.jy(a.x,a.y)
return p==null?A.fz:p}return A.iT},
jm(a){if(a.w===8){if(a===t.S)return A.fx
if(a===t.i||a===t.H)return A.j7
if(a===t.N)return A.ja
if(a===t.y)return A.ep}return null},
iY(a){var s=this,r=A.iS
if(A.am(s))r=A.iK
else if(s===t.K)r=A.iJ
else if(A.aF(s)){r=A.iU
if(s===t.x)r=A.em
else if(s===t.w)r=A.fo
else if(s===t.u)r=A.iE
else if(s===t.B)r=A.iI
else if(s===t.I)r=A.iG
else if(s===t.A)r=A.fn}else if(s===t.S)r=A.el
else if(s===t.N)r=A.en
else if(s===t.y)r=A.iD
else if(s===t.H)r=A.iH
else if(s===t.i)r=A.iF
else if(s===t.m)r=A.fm
s.a=r
return s.a(a)},
iT(a){var s=this
if(a==null)return A.aF(s)
return A.jN(v.typeUniverse,A.jL(a,s),s)},
iV(a){if(a==null)return!0
return this.x.b(a)},
jb(a){var s,r=this
if(a==null)return A.aF(r)
s=r.f
if(a instanceof A.i)return!!a[s]
return!!J.ak(a)[s]},
j6(a){var s,r=this
if(a==null)return A.aF(r)
if(typeof a!="object")return!1
if(Array.isArray(a))return!0
s=r.f
if(a instanceof A.i)return!!a[s]
return!!J.ak(a)[s]},
j5(a){var s=this
if(a==null)return!1
if(typeof a=="object"){if(a instanceof A.i)return!!a[s.f]
return!0}if(typeof a=="function")return!0
return!1},
fy(a){if(typeof a=="object"){if(a instanceof A.i)return t.m.b(a)
return!0}if(typeof a=="function")return!0
return!1},
iS(a){var s=this
if(a==null){if(A.aF(s))return a}else if(s.b(a))return a
throw A.u(A.ft(a,s),new Error())},
iU(a){var s=this
if(a==null||s.b(a))return a
throw A.u(A.ft(a,s),new Error())},
ft(a,b){return new A.bi("TypeError: "+A.f2(a,A.E(b,null)))},
f2(a,b){return A.cu(a)+": type '"+A.E(A.er(a),null)+"' is not a subtype of type '"+b+"'"},
F(a,b){return new A.bi("TypeError: "+A.f2(a,b))},
j3(a){var s=this
return s.x.b(a)||A.e8(v.typeUniverse,s).b(a)},
j8(a){return a!=null},
iJ(a){if(a!=null)return a
throw A.u(A.F(a,"Object"),new Error())},
jc(a){return!0},
iK(a){return a},
fz(a){return!1},
ep(a){return!0===a||!1===a},
iD(a){if(!0===a)return!0
if(!1===a)return!1
throw A.u(A.F(a,"bool"),new Error())},
iE(a){if(!0===a)return!0
if(!1===a)return!1
if(a==null)return a
throw A.u(A.F(a,"bool?"),new Error())},
iF(a){if(typeof a=="number")return a
throw A.u(A.F(a,"double"),new Error())},
iG(a){if(typeof a=="number")return a
if(a==null)return a
throw A.u(A.F(a,"double?"),new Error())},
fx(a){return typeof a=="number"&&Math.floor(a)===a},
el(a){if(typeof a=="number"&&Math.floor(a)===a)return a
throw A.u(A.F(a,"int"),new Error())},
em(a){if(typeof a=="number"&&Math.floor(a)===a)return a
if(a==null)return a
throw A.u(A.F(a,"int?"),new Error())},
j7(a){return typeof a=="number"},
iH(a){if(typeof a=="number")return a
throw A.u(A.F(a,"num"),new Error())},
iI(a){if(typeof a=="number")return a
if(a==null)return a
throw A.u(A.F(a,"num?"),new Error())},
ja(a){return typeof a=="string"},
en(a){if(typeof a=="string")return a
throw A.u(A.F(a,"String"),new Error())},
fo(a){if(typeof a=="string")return a
if(a==null)return a
throw A.u(A.F(a,"String?"),new Error())},
fm(a){if(A.fy(a))return a
throw A.u(A.F(a,"JSObject"),new Error())},
fn(a){if(a==null)return a
if(A.fy(a))return a
throw A.u(A.F(a,"JSObject?"),new Error())},
fC(a,b){var s,r,q
for(s="",r="",q=0;q<a.length;++q,r=", ")s+=r+A.E(a[q],b)
return s},
jh(a,b){var s,r,q,p,o,n,m=a.x,l=a.y
if(""===m)return"("+A.fC(l,b)+")"
s=l.length
r=m.split(",")
q=r.length-s
for(p="(",o="",n=0;n<s;++n,o=", "){p+=o
if(q===0)p+="{"
p+=A.E(l[n],b)
if(q>=0)p+=" "+r[q];++q}return p+"})"},
fu(a1,a2,a3){var s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,c,b,a=", ",a0=null
if(a3!=null){s=a3.length
if(a2==null)a2=A.j([],t.s)
else a0=a2.length
r=a2.length
for(q=s;q>0;--q)a2.push("T"+(r+q))
for(p=t.X,o="<",n="",q=0;q<s;++q,n=a){o=o+n+a2[a2.length-1-q]
m=a3[q]
l=m.w
if(!(l===2||l===3||l===4||l===5||m===p))o+=" extends "+A.E(m,a2)}o+=">"}else o=""
p=a1.x
k=a1.y
j=k.a
i=j.length
h=k.b
g=h.length
f=k.c
e=f.length
d=A.E(p,a2)
for(c="",b="",q=0;q<i;++q,b=a)c+=b+A.E(j[q],a2)
if(g>0){c+=b+"["
for(b="",q=0;q<g;++q,b=a)c+=b+A.E(h[q],a2)
c+="]"}if(e>0){c+=b+"{"
for(b="",q=0;q<e;q+=3,b=a){c+=b
if(f[q+1])c+="required "
c+=A.E(f[q+2],a2)+" "+f[q]}c+="}"}if(a0!=null){a2.toString
a2.length=a0}return o+"("+c+") => "+d},
E(a,b){var s,r,q,p,o,n,m=a.w
if(m===5)return"erased"
if(m===2)return"dynamic"
if(m===3)return"void"
if(m===1)return"Never"
if(m===4)return"any"
if(m===6){s=a.x
r=A.E(s,b)
q=s.w
return(q===11||q===12?"("+r+")":r)+"?"}if(m===7)return"FutureOr<"+A.E(a.x,b)+">"
if(m===8){p=A.jr(a.x)
o=a.y
return o.length>0?p+("<"+A.fC(o,b)+">"):p}if(m===10)return A.jh(a,b)
if(m===11)return A.fu(a,b,null)
if(m===12)return A.fu(a.x,b,a.y)
if(m===13){n=a.x
return b[b.length-1-n]}return"?"},
jr(a){var s=A.fR(a)
if(s!=null)return s
return"minified:"+a},
ij(a,b){var s=a.tR[b]
while(typeof s=="string")s=a.tR[s]
return s},
ii(a,b){var s,r,q,p,o,n=a.eT,m=n[b]
if(m==null)return A.dm(a,b,!1)
else if(typeof m=="number"){s=m
r=A.bl(a,5,"#")
q=A.dv(s)
for(p=0;p<s;++p)q[p]=r
o=A.bk(a,b,q)
n[b]=o
return o}else return m},
ih(a,b){return A.fk(a.tR,b)},
ig(a,b){return A.fk(a.eT,b)},
dm(a,b,c){var s,r=a.eC,q=r.get(b)
if(q!=null)return q
s=A.fa(a,null,b,!1)
r.set(b,s)
return s},
bm(a,b,c){var s,r,q=b.z
if(q==null)q=b.z=new Map()
s=q.get(c)
if(s!=null)return s
r=A.fa(a,b,c,!0)
q.set(c,r)
return r},
fb(a,b,c){var s,r,q,p=b.Q
if(p==null)p=b.Q=new Map()
s=c.as
r=p.get(s)
if(r!=null)return r
q=A.ed(a,b,c.w===9?c.y:[c])
p.set(s,q)
return q},
fa(a,b,c,d){return A.i7(A.i1(a,b,c,d))},
a5(a,b){b.a=A.iY
b.b=A.iZ
return b},
bl(a,b,c){var s,r,q=a.eC.get(c)
if(q!=null)return q
s=new A.J(null,null)
s.w=b
s.as=c
r=A.a5(a,s)
a.eC.set(c,r)
return r},
f8(a,b,c){var s,r=b.as+"?",q=a.eC.get(r)
if(q!=null)return q
s=A.id(a,b,r,c)
a.eC.set(r,s)
return s},
id(a,b,c,d){var s,r,q
if(d){s=b.w
r=!0
if(!A.am(b))if(!(b===t.P||b===t.T))if(s!==6)r=s===7&&A.aF(b.x)
if(r)return b
else if(s===1)return t.P}q=new A.J(null,null)
q.w=6
q.x=b
q.as=c
return A.a5(a,q)},
f7(a,b,c){var s,r=b.as+"/",q=a.eC.get(r)
if(q!=null)return q
s=A.ib(a,b,r,c)
a.eC.set(r,s)
return s},
ib(a,b,c,d){var s,r
if(d){s=b.w
if(A.am(b)||b===t.K)return b
else if(s===1)return A.bk(a,"Y",[b])
else if(b===t.P||b===t.T)return t.W}r=new A.J(null,null)
r.w=7
r.x=b
r.as=c
return A.a5(a,r)},
ie(a,b){var s,r,q=""+b+"^",p=a.eC.get(q)
if(p!=null)return p
s=new A.J(null,null)
s.w=13
s.x=b
s.as=q
r=A.a5(a,s)
a.eC.set(q,r)
return r},
bj(a){var s,r,q,p=a.length
for(s="",r="",q=0;q<p;++q,r=",")s+=r+a[q].as
return s},
ia(a){var s,r,q,p,o,n=a.length
for(s="",r="",q=0;q<n;q+=3,r=","){p=a[q]
o=a[q+1]?"!":":"
s+=r+p+o+a[q+2].as}return s},
bk(a,b,c){var s,r,q,p=b
if(c.length>0)p+="<"+A.bj(c)+">"
s=a.eC.get(p)
if(s!=null)return s
r=new A.J(null,null)
r.w=8
r.x=b
r.y=c
if(c.length>0)r.c=c[0]
r.as=p
q=A.a5(a,r)
a.eC.set(p,q)
return q},
ed(a,b,c){var s,r,q,p,o,n
if(b.w===9){s=b.x
r=b.y.concat(c)}else{r=c
s=b}q=s.as+(";<"+A.bj(r)+">")
p=a.eC.get(q)
if(p!=null)return p
o=new A.J(null,null)
o.w=9
o.x=s
o.y=r
o.as=q
n=A.a5(a,o)
a.eC.set(q,n)
return n},
f9(a,b,c){var s,r,q="+"+(b+"("+A.bj(c)+")"),p=a.eC.get(q)
if(p!=null)return p
s=new A.J(null,null)
s.w=10
s.x=b
s.y=c
s.as=q
r=A.a5(a,s)
a.eC.set(q,r)
return r},
f6(a,b,c){var s,r,q,p,o,n=b.as,m=c.a,l=m.length,k=c.b,j=k.length,i=c.c,h=i.length,g="("+A.bj(m)
if(j>0){s=l>0?",":""
g+=s+"["+A.bj(k)+"]"}if(h>0){s=l>0?",":""
g+=s+"{"+A.ia(i)+"}"}r=n+(g+")")
q=a.eC.get(r)
if(q!=null)return q
p=new A.J(null,null)
p.w=11
p.x=b
p.y=c
p.as=r
o=A.a5(a,p)
a.eC.set(r,o)
return o},
ee(a,b,c,d){var s,r=b.as+("<"+A.bj(c)+">"),q=a.eC.get(r)
if(q!=null)return q
s=A.ic(a,b,c,r,d)
a.eC.set(r,s)
return s},
ic(a,b,c,d,e){var s,r,q,p,o,n,m,l
if(e){s=c.length
r=A.dv(s)
for(q=0,p=0;p<s;++p){o=c[p]
if(o.w===1){r[p]=o;++q}}if(q>0){n=A.ah(a,b,r,0)
m=A.aB(a,c,r,0)
return A.ee(a,n,m,c!==m)}}l=new A.J(null,null)
l.w=12
l.x=b
l.y=c
l.as=d
return A.a5(a,l)},
i1(a,b,c,d){return{u:a,e:b,r:c,s:[],p:0,n:d}},
i7(a){var s,r,q,p,o,n,m,l=a.r,k=a.s
for(s=l.length,r=0;r<s;){q=l.charCodeAt(r)
if(q>=48&&q<=57)r=A.i3(r+1,q,l,k)
else if((((q|32)>>>0)-97&65535)<26||q===95||q===36||q===124)r=A.f4(a,r,l,k,!1)
else if(q===46)r=A.f4(a,r,l,k,!0)
else{++r
switch(q){case 44:break
case 58:k.push(!1)
break
case 33:k.push(!0)
break
case 59:k.push(A.af(a.u,a.e,k.pop()))
break
case 94:k.push(A.ie(a.u,k.pop()))
break
case 35:k.push(A.bl(a.u,5,"#"))
break
case 64:k.push(A.bl(a.u,2,"@"))
break
case 126:k.push(A.bl(a.u,3,"~"))
break
case 60:k.push(a.p)
a.p=k.length
break
case 62:A.i5(a,k)
break
case 38:A.i4(a,k)
break
case 63:p=a.u
k.push(A.f8(p,A.af(p,a.e,k.pop()),a.n))
break
case 47:p=a.u
k.push(A.f7(p,A.af(p,a.e,k.pop()),a.n))
break
case 40:k.push(-3)
k.push(a.p)
a.p=k.length
break
case 41:A.i2(a,k)
break
case 91:k.push(a.p)
a.p=k.length
break
case 93:o=k.splice(a.p)
A.f5(a.u,a.e,o)
a.p=k.pop()
k.push(o)
k.push(-1)
break
case 123:k.push(a.p)
a.p=k.length
break
case 125:o=k.splice(a.p)
A.i8(a.u,a.e,o)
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
return A.af(a.u,a.e,m)},
i3(a,b,c,d){var s,r,q=b-48
for(s=c.length;a<s;++a){r=c.charCodeAt(a)
if(!(r>=48&&r<=57))break
q=q*10+(r-48)}d.push(q)
return a},
f4(a,b,c,d,e){var s,r,q,p,o,n,m=b+1
for(s=c.length;m<s;++m){r=c.charCodeAt(m)
if(r===46){if(e)break
e=!0}else{if(!((((r|32)>>>0)-97&65535)<26||r===95||r===36||r===124))q=r>=48&&r<=57
else q=!0
if(!q)break}}p=c.substring(b,m)
if(e){s=a.u
o=a.e
if(o.w===9)o=o.x
n=A.ij(s,o.x)[p]
if(n==null)A.an('No "'+p+'" in "'+A.hN(o)+'"')
d.push(A.bm(s,o,n))}else d.push(p)
return m},
i5(a,b){var s,r=a.u,q=A.f3(a,b),p=b.pop()
if(typeof p=="string")b.push(A.bk(r,p,q))
else{s=A.af(r,a.e,p)
switch(s.w){case 11:b.push(A.ee(r,s,q,a.n))
break
default:b.push(A.ed(r,s,q))
break}}},
i2(a,b){var s,r,q,p=a.u,o=b.pop(),n=null,m=null
if(typeof o=="number")switch(o){case-1:n=b.pop()
break
case-2:m=b.pop()
break
default:b.push(o)
break}else b.push(o)
s=A.f3(a,b)
o=b.pop()
switch(o){case-3:o=b.pop()
if(n==null)n=p.sEA
if(m==null)m=p.sEA
r=A.af(p,a.e,o)
q=new A.c9()
q.a=s
q.b=n
q.c=m
b.push(A.f6(p,r,q))
return
case-4:b.push(A.f9(p,b.pop(),s))
return
default:throw A.a(A.bx("Unexpected state under `()`: "+A.k(o)))}},
i4(a,b){var s=b.pop()
if(0===s){b.push(A.bl(a.u,1,"0&"))
return}if(1===s){b.push(A.bl(a.u,4,"1&"))
return}throw A.a(A.bx("Unexpected extended operation "+A.k(s)))},
f3(a,b){var s=b.splice(a.p)
A.f5(a.u,a.e,s)
a.p=b.pop()
return s},
af(a,b,c){if(typeof c=="string")return A.bk(a,c,a.sEA)
else if(typeof c=="number"){b.toString
return A.i6(a,b,c)}else return c},
f5(a,b,c){var s,r=c.length
for(s=0;s<r;++s)c[s]=A.af(a,b,c[s])},
i8(a,b,c){var s,r=c.length
for(s=2;s<r;s+=3)c[s]=A.af(a,b,c[s])},
i6(a,b,c){var s,r,q=b.w
if(q===9){if(c===0)return b.x
s=b.y
r=s.length
if(c<=r)return s[c-1]
c-=r
b=b.x
q=b.w}else if(c===0)return b
if(q!==8)throw A.a(A.bx("Indexed base must be an interface type"))
s=b.y
if(c<=s.length)return s[c-1]
throw A.a(A.bx("Bad index "+c+" for "+b.h(0)))},
jN(a,b,c){var s,r=b.d
if(r==null)r=b.d=new Map()
s=r.get(c)
if(s==null){s=A.t(a,b,null,c,null)
r.set(c,s)}return s},
t(a,b,c,d,e){var s,r,q,p,o,n,m,l,k,j,i
if(b===d)return!0
if(A.am(d))return!0
s=b.w
if(s===4)return!0
if(A.am(b))return!1
if(b.w===1)return!0
r=s===13
if(r)if(A.t(a,c[b.x],c,d,e))return!0
q=d.w
p=t.P
if(b===p||b===t.T){if(q===7)return A.t(a,b,c,d.x,e)
return d===p||d===t.T||q===6}if(d===t.K){if(s===7)return A.t(a,b.x,c,d,e)
return s!==6}if(s===7){if(!A.t(a,b.x,c,d,e))return!1
return A.t(a,A.e8(a,b),c,d,e)}if(s===6)return A.t(a,p,c,d,e)&&A.t(a,b.x,c,d,e)
if(q===7){if(A.t(a,b,c,d.x,e))return!0
return A.t(a,b,c,A.e8(a,d),e)}if(q===6)return A.t(a,b,c,p,e)||A.t(a,b,c,d.x,e)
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
if(!A.t(a,j,c,i,e)||!A.t(a,i,e,j,c))return!1}return A.fw(a,b.x,c,d.x,e)}if(q===11){if(b===t.g)return!0
if(p)return!1
return A.fw(a,b,c,d,e)}if(s===8){if(q!==8)return!1
return A.j4(a,b,c,d,e)}if(o&&q===10)return A.j9(a,b,c,d,e)
return!1},
fw(a3,a4,a5,a6,a7){var s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,c,b,a,a0,a1,a2
if(!A.t(a3,a4.x,a5,a6.x,a7))return!1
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
if(!A.t(a3,p[h],a7,g,a5))return!1}for(h=0;h<m;++h){g=l[h]
if(!A.t(a3,p[o+h],a7,g,a5))return!1}for(h=0;h<i;++h){g=l[m+h]
if(!A.t(a3,k[h],a7,g,a5))return!1}f=s.c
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
if(!A.t(a3,e[a+2],a7,g,a5))return!1
break}}while(b<d){if(f[b+1])return!1
b+=3}return!0},
j4(a,b,c,d,e){var s,r,q,p,o,n=b.x,m=d.x
while(n!==m){s=a.tR[n]
if(s==null)return!1
if(typeof s=="string"){n=s
continue}r=s[m]
if(r==null)return!1
q=r.length
p=q>0?new Array(q):v.typeUniverse.sEA
for(o=0;o<q;++o)p[o]=A.bm(a,b,r[o])
return A.fl(a,p,null,c,d.y,e)}return A.fl(a,b.y,null,c,d.y,e)},
fl(a,b,c,d,e,f){var s,r=b.length
for(s=0;s<r;++s)if(!A.t(a,b[s],d,e[s],f))return!1
return!0},
j9(a,b,c,d,e){var s,r=b.y,q=d.y,p=r.length
if(p!==q.length)return!1
if(b.x!==d.x)return!1
for(s=0;s<p;++s)if(!A.t(a,r[s],c,q[s],e))return!1
return!0},
aF(a){var s=a.w,r=!0
if(!(a===t.P||a===t.T))if(!A.am(a))if(s!==6)r=s===7&&A.aF(a.x)
return r},
am(a){var s=a.w
return s===2||s===3||s===4||s===5||a===t.X},
fk(a,b){var s,r,q=Object.keys(b),p=q.length
for(s=0;s<p;++s){r=q[s]
a[r]=b[r]}},
dv(a){return a>0?new Array(a):v.typeUniverse.sEA},
J:function J(a,b){var _=this
_.a=a
_.b=b
_.r=_.f=_.d=_.c=null
_.w=0
_.as=_.Q=_.z=_.y=_.x=null},
c9:function c9(){this.c=this.b=this.a=null},
dl:function dl(a){this.a=a},
c8:function c8(){},
bi:function bi(a){this.a=a},
hY(){var s,r,q
if(self.scheduleImmediate!=null)return A.ju()
if(self.MutationObserver!=null&&self.document!=null){s={}
r=self.document.createElement("div")
q=self.document.createElement("span")
s.a=null
new self.MutationObserver(A.aE(new A.cX(s),1)).observe(r,{childList:true})
return new A.cW(s,r,q)}else if(self.setImmediate!=null)return A.jv()
return A.jw()},
hZ(a){self.scheduleImmediate(A.aE(new A.cY(a),0))},
i_(a){self.setImmediate(A.aE(new A.cZ(a),0))},
i0(a){A.i9(0,a)},
i9(a,b){var s=new A.dj()
s.bd(a,b)
return s},
fB(a){return new A.c4(new A.w($.v,a.j("w<0>")),a.j("c4<0>"))},
fs(a,b){a.$2(0,null)
b.b=!0
return b.a},
fp(a,b){A.iL(a,b)},
fr(a,b){var s=b.a
if(b.$ti.j("Y<1>").b(a))s.ao(a)
else s.aq(a)},
fq(a,b){var s=A.aG(a),r=A.bu(a),q=A.fv(s,r)
s=new A.N(s,r)
r=b.a
if(b.b)r.a2(s)
else r.a1(s)},
iL(a,b){var s,r,q=new A.dw(b),p=new A.dx(b)
if(a instanceof A.w)a.aF(q,p,t.z)
else{s=t.z
if(a instanceof A.w)a.al(q,p,s)
else{r=new A.w($.v,t.c)
r.a=8
r.c=a
r.aF(q,p,s)}}},
fG(a){var s=function(b,c){return function(d,e){while(true){try{b(d,e)
break}catch(q){e=q
d=c}}}}(a,1),r=$.v
return r.aA(r,new A.dG(s))},
fv(a,b){var s=$.v
if(s===B.e)return null
s.bk(s,a,b)
return null},
j0(a,b){if($.v!==B.e)A.fv(a,b)
if(t.Q.b(a)){b=a.gP()
if(b==null){A.hM(a,B.h)
b=B.h}}else b=B.h
return new A.N(a,b)},
eb(a,b,c){var s,r,q,p,o={},n=o.a=a
while(s=n.a,(s&4)!==0){n=n.c
o.a=n}if(n===b){s=A.hO()
b.a1(new A.N(new A.H(!0,n,null,"Cannot complete a future with itself"),s))
return}r=b.a&1
s=n.a=s|r
if((s&24)===0){q=b.c
b.a=b.a&1|4
b.c=n
n.az(q)
return}if(!c)if(b.c==null)n=(s&16)===0||r!==0
else n=!1
else n=!0
if(n){q=b.S()
b.R(o.a)
A.ay(b,q)
return}b.a^=2
p=b.b
p.K(p,new A.d4(o,b))},
ay(a,b){var s,r,q,p,o,n,m,l,k,j,i,h={},g=h.a=a
for(;;){s={}
r=g.a
q=(r&16)===0
p=!q
if(b==null){if(p&&(r&1)===0){r=g.c
g=g.b
g.bp(g,r.a,r.b)}return}s.a=b
o=b.a
for(g=b;o!=null;g=o,o=n){g.a=null
A.ay(h.a,g)
s.a=o
n=o.a}m=h.a.c
s.b=p
s.c=m
if(q){r=g.c
r=(r&1)!==0||(r&15)===8}else r=!0
if(r){l=g.b.b
k=$.v
if(k!==l)$.v=l
else k=null
g=g.c
if((g&15)===8)new A.d8(s,h,p).$0()
else if(q){if((g&1)!==0)new A.d7(s,m).$0()}else if((g&2)!==0)new A.d6(h,s).$0()
if(k!=null)$.v=k
g=s.c
if(g instanceof A.w){r=s.a.$ti
r=r.j("Y<2>").b(g)||!r.y[1].b(g)}else r=!1
if(r){j=s.a.b
if((g.a&24)!==0){i=j.c
j.c=null
b=j.T(i)
j.a=g.a&30|j.a&1
j.c=g.c
h.a=g
continue}else A.eb(g,j,!0)
return}}j=s.a.b
i=j.c
j.c=null
b=j.T(i)
g=s.b
r=s.c
if(!g){j.a=8
j.c=r}else{j.a=j.a&1|16
j.c=r}h.a=j
g=j}},
ji(a,b){if(t.C.b(a))return b.aA(b,a)
if(t.v.b(a))return b.aB(b,a)
throw A.a(A.eC(a,"onError",u.c))},
jf(){var s,r
for(s=$.aA;s!=null;s=$.aA){$.bs=null
r=s.b
$.aA=r
if(r==null)$.br=null
s.a.$0()}},
jo(){$.eq=!0
try{A.jf()}finally{$.bs=null
$.eq=!1
if($.aA!=null)$.eA().$1(A.fI())}},
fE(a){var s=new A.c5(a),r=$.br
if(r==null){$.aA=$.br=s
if(!$.eq)$.eA().$1(A.fI())}else $.br=r.b=s},
jl(a){var s,r,q,p=$.aA
if(p==null){A.fE(a)
$.bs=$.br
return}s=new A.c5(a)
r=$.bs
if(r==null){s.b=p
$.aA=$.bs=s}else{q=r.b
s.b=q
$.bs=r.b=s
if(q==null)$.br=s}},
k2(a){A.et(a,"stream",t.K)
return new A.ch()},
jj(a,b){A.jl(new A.dE(a,b))},
jk(a,b){if(B.e!==a)b=a.bJ(b,t.n)
A.fE(b)},
cX:function cX(a){this.a=a},
cW:function cW(a,b,c){this.a=a
this.b=b
this.c=c},
cY:function cY(a){this.a=a},
cZ:function cZ(a){this.a=a},
dj:function dj(){},
dk:function dk(a,b){this.a=a
this.b=b},
c4:function c4(a,b){this.a=a
this.b=!1
this.$ti=b},
dw:function dw(a){this.a=a},
dx:function dx(a){this.a=a},
dG:function dG(a){this.a=a},
N:function N(a,b){this.a=a
this.b=b},
c6:function c6(){},
b9:function b9(a,b){this.a=a
this.$ti=b},
ax:function ax(a,b,c,d,e){var _=this
_.a=null
_.b=a
_.c=b
_.d=c
_.e=d
_.$ti=e},
w:function w(a,b){var _=this
_.a=0
_.b=a
_.c=null
_.$ti=b},
d1:function d1(a,b){this.a=a
this.b=b},
d5:function d5(a,b){this.a=a
this.b=b},
d4:function d4(a,b){this.a=a
this.b=b},
d3:function d3(a,b){this.a=a
this.b=b},
d2:function d2(a,b){this.a=a
this.b=b},
d8:function d8(a,b,c){this.a=a
this.b=b
this.c=c},
d9:function d9(a,b){this.a=a
this.b=b},
da:function da(a){this.a=a},
d7:function d7(a,b){this.a=a
this.b=b},
d6:function d6(a,b){this.a=a
this.b=b},
c5:function c5(a){this.a=a
this.b=null},
ch:function ch(){},
cT:function cT(){},
cU:function cU(a,b,c){this.a=a
this.b=b
this.c=c},
dE:function dE(a,b){this.a=a
this.b=b},
eM(a,b,c){return A.jB(a,new A.ac(b.j("@<0>").C(c).j("ac<1,2>")))},
e5(a,b){return new A.ac(a.j("@<0>").C(b).j("ac<1,2>"))},
hy(a){var s,r=A.a6(a),q=new J.X(a,a.length,r.j("X<1>"))
if(q.m()){s=q.d
return s==null?r.c.a(s):s}return null},
e6(a){var s,r
if(A.ey(a))return"{...}"
s=new A.A("")
try{r={}
$.ai.push(a)
s.a+="{"
r.a=!0
a.F(0,new A.cE(r,s))
s.a+="}"}finally{$.ai.pop()}r=s.a
return r.charCodeAt(0)==0?r:r},
e:function e(){},
Q:function Q(){},
cE:function cE(a,b){this.a=a
this.b=b},
cj:function cj(){},
aX:function aX(){},
aw:function aw(a,b){this.a=a
this.$ti=b},
at:function at(){},
bn:function bn(){},
jg(a,b){var s,r,q,p=null
try{p=JSON.parse(a)}catch(r){s=A.aG(r)
q=A.y(String(s),null,null)
throw A.a(q)}q=A.dy(p)
return q},
dy(a){var s
if(a==null)return null
if(typeof a!="object")return a
if(!Array.isArray(a))return new A.ca(a,Object.create(null))
for(s=0;s<a.length;++s)a[s]=A.dy(a[s])
return a},
iB(a,b,c){var s,r,q,p,o=c-b
if(o<=4096)s=$.h8()
else s=new Uint8Array(o)
for(r=J.ck(a),q=0;q<o;++q){p=r.k(a,b+q)
if((p&255)!==p)p=255
s[q]=p}return s},
iA(a,b,c,d){var s=a?$.h7():$.h6()
if(s==null)return null
if(0===c&&d===b.length)return A.fj(s,b)
return A.fj(s,b.subarray(c,d))},
fj(a,b){var s,r
try{s=a.decode(b)
return s}catch(r){}return null},
eD(a,b,c,d,e,f){if(B.b.Z(f,4)!==0)throw A.a(A.y("Invalid base64 padding, padded length must be multiple of four, is "+f,a,c))
if(d+e!==f)throw A.a(A.y("Invalid base64 padding, '=' not at the end",a,b))
if(e>2)throw A.a(A.y("Invalid base64 padding, more than two '=' characters",a,b))},
iC(a){switch(a){case 65:return"Missing extension byte"
case 67:return"Unexpected extension byte"
case 69:return"Invalid UTF-8 byte"
case 71:return"Overlong encoding"
case 73:return"Out of unicode range"
case 75:return"Encoded surrogate"
case 77:return"Unfinished UTF-8 octet sequence"
default:return""}},
ca:function ca(a,b){this.a=a
this.b=b
this.c=null},
cb:function cb(a){this.a=a},
dt:function dt(){},
ds:function ds(){},
co:function co(){},
cp:function cp(){},
bA:function bA(){},
bC:function bC(){},
ct:function ct(){},
cB:function cB(){},
cC:function cC(a){this.a=a},
cQ:function cQ(){},
cS:function cS(){},
du:function du(a){this.b=0
this.c=a},
cR:function cR(a){this.a=a},
dr:function dr(a){this.a=a
this.b=16
this.c=0},
jM(a){var s=A.eR(a,null)
if(s!=null)return s
throw A.a(A.y(a,null,null))},
hp(a,b){a=A.u(a,new Error())
a.stack=b.h(0)
throw a},
eO(a,b,c,d){var s,r=c?J.hC(a,d):J.hB(a,d)
if(a!==0&&b!=null)for(s=0;s<r.length;++s)r[s]=b
return r},
hF(a,b,c){var s,r,q=A.j([],c.j("o<0>"))
for(s=a.length,r=0;r<a.length;a.length===s||(0,A.cl)(a),++r)q.push(a[r])
q.$flags=1
return q},
eN(a,b){var s,r=A.j([],b.j("o<0>"))
for(s=J.aH(a);s.m();)r.push(s.gn())
return r},
eX(a,b,c){var s,r
A.e7(b,"start")
if(c!=null){s=c-b
if(s<0)throw A.a(A.D(c,b,null,"end",null))
if(s===0)return""}r=A.hP(a,b,c)
return r},
hP(a,b,c){var s=a.length
if(b>=s)return""
return A.hL(a,b,c==null||c>s?s:c)},
eU(a,b){return new A.cz(a,A.eK(a,!1,b,!1,!1,""))},
eW(a,b,c){var s=J.aH(b)
if(!s.m())return a
if(c.length===0){do a+=A.k(s.gn())
while(s.m())}else{a+=A.k(s.gn())
while(s.m())a=a+c+A.k(s.gn())}return a},
fi(a,b,c,d){var s,r,q,p,o,n="0123456789ABCDEF"
if(c===B.d){s=$.h4()
s=s.b.test(b)}else s=!1
if(s)return b
r=B.y.ab(b)
for(s=r.length,q=0,p="";q<s;++q){o=r[q]
if(o<128&&(u.f.charCodeAt(o)&a)!==0)p+=A.a1(o)
else p=d&&o===32?p+"+":p+"%"+n[o>>>4&15]+n[o&15]}return p.charCodeAt(0)==0?p:p},
is(a){var s,r,q
if(!$.h5())return A.it(a)
s=new URLSearchParams()
a.F(0,new A.dq(s))
r=s.toString()
q=r.length
if(q>0&&r[q-1]==="=")r=B.a.i(r,0,q-1)
return r.replace(/=&|\*|%7E/g,b=>b==="=&"?"&":b==="*"?"%2A":"~")},
hO(){return A.bu(new Error())},
cu(a){if(typeof a=="number"||A.ep(a)||a==null)return J.ao(a)
if(typeof a=="string")return JSON.stringify(a)
return A.eS(a)},
hq(a,b){A.et(a,"error",t.K)
A.et(b,"stackTrace",t.l)
A.hp(a,b)},
bx(a){return new A.bw(a)},
M(a,b){return new A.H(!1,null,b,a)},
eC(a,b,c){return new A.H(!0,a,b,c)},
D(a,b,c,d,e){return new A.b3(b,c,!0,a,d,"Invalid value")},
b4(a,b,c){if(0>a||a>c)throw A.a(A.D(a,0,c,"start",null))
if(b!=null){if(a>b||b>c)throw A.a(A.D(b,a,c,"end",null))
return b}return c},
e7(a,b){if(a<0)throw A.a(A.D(a,0,null,b,null))
return a},
e1(a,b,c,d){return new A.bD(b,!0,a,d,"Index out of range")},
c0(a){return new A.b8(a)},
eZ(a){return new A.bY(a)},
e9(a){return new A.b7(a)},
ap(a){return new A.bB(a)},
y(a,b,c){return new A.O(a,b,c)},
hz(a,b,c){var s,r
if(A.ey(a)){if(b==="("&&c===")")return"(...)"
return b+"..."+c}s=A.j([],t.s)
$.ai.push(a)
try{A.jd(a,s)}finally{$.ai.pop()}r=A.eW(b,s,", ")+c
return r.charCodeAt(0)==0?r:r},
e2(a,b,c){var s,r
if(A.ey(a))return b+"..."+c
s=new A.A(b)
$.ai.push(a)
try{r=s
r.a=A.eW(r.a,a,", ")}finally{$.ai.pop()}s.a+=c
r=s.a
return r.charCodeAt(0)==0?r:r},
jd(a,b){var s,r,q,p,o,n,m,l=a.gA(a),k=0,j=0
for(;;){if(!(k<80||j<3))break
if(!l.m())return
s=A.k(l.gn())
b.push(s)
k+=s.length+2;++j}if(!l.m()){if(j<=5)return
r=b.pop()
q=b.pop()}else{p=l.gn();++j
if(!l.m()){if(j<=4){b.push(A.k(p))
return}r=A.k(p)
q=b.pop()
k+=r.length+2}else{o=l.gn();++j
for(;l.m();p=o,o=n){n=l.gn();++j
if(j>100){for(;;){if(!(k>75&&j>3))break
k-=b.pop().length+2;--j}b.push("...")
return}}q=A.k(p)
r=A.k(o)
k+=r.length+q.length+4}}if(j>b.length+2){k+=5
m="..."}else m=null
for(;;){if(!(k>80&&b.length>3))break
k-=b.pop().length+2
if(m==null){k+=5
m="..."}}if(m!=null)b.push(m)
b.push(q)
b.push(r)},
hI(a,b,c,d){var s
if(B.f===c){s=B.b.gp(a)
b=J.W(b)
return A.ea(A.a3(A.a3($.e_(),s),b))}if(B.f===d){s=B.b.gp(a)
b=J.W(b)
c=J.W(c)
return A.ea(A.a3(A.a3(A.a3($.e_(),s),b),c))}s=B.b.gp(a)
b=J.W(b)
c=J.W(c)
d=J.W(d)
d=A.ea(A.a3(A.a3(A.a3(A.a3($.e_(),s),b),c),d))
return d},
c3(a4,a5,a6){var s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,c,b,a,a0,a1,a2,a3=null
a6=a4.length
s=a5+5
if(a6>=s){r=((a4.charCodeAt(a5+4)^58)*3|a4.charCodeAt(a5)^100|a4.charCodeAt(a5+1)^97|a4.charCodeAt(a5+2)^116|a4.charCodeAt(a5+3)^97)>>>0
if(r===0)return A.f_(a5>0||a6<a6?B.a.i(a4,a5,a6):a4,5,a3).gb0()
else if(r===32)return A.f_(B.a.i(a4,s,a6),0,a3).gb0()}q=A.eO(8,0,!1,t.S)
q[0]=0
p=a5-1
q[1]=p
q[2]=p
q[7]=p
q[3]=a5
q[4]=a5
q[5]=a6
q[6]=a6
if(A.fD(a4,a5,a6,0,q)>=14)q[7]=a6
o=q[1]
if(o>=a5)if(A.fD(a4,a5,o,20,q)===20)q[7]=o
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
if(s){a4=B.a.H(a4,l,k,"/");++k;++j;++a6}else{a4=B.a.i(a4,a5,l)+"/"+B.a.i(a4,k,a6)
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
if(s){a4=B.a.H(a4,m,l,"")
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
if(s){a4=B.a.H(a4,m,l,"")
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
j-=a5}return new A.cg(a4,o,n,m,l,k,j,h)}if(h==null)if(o>a5)h=A.iu(a4,a5,o)
else{if(o===a5)A.az(a4,a5,"Invalid empty scheme")
h=""}d=a3
if(n>a5){c=o+3
b=c<n?A.iv(a4,c,n-1):""
a=A.ip(a4,n,m,!1)
s=m+1
if(s<l){a0=A.eR(B.a.i(a4,s,l),a3)
d=A.ir(a0==null?A.an(A.y("Invalid port",a4,s)):a0,h)}}else{a=a3
b=""}a1=A.iq(a4,l,k,a3,h,a!=null)
a2=k<j?A.eh(a4,k+1,j,a3):a3
return A.ef(h,b,a,d,a1,a2,j<a6?A.io(a4,j+1,a6):a3)},
hX(a){var s,r,q=0,p=null
try{s=A.c3(a,q,p)
return s}catch(r){if(A.aG(r) instanceof A.O)return null
else throw r}},
f1(a){var s=t.N
return B.c.bQ(A.j(a.split("&"),t.s),A.e5(s,s),new A.cP(B.d))},
c2(a,b,c){throw A.a(A.y("Illegal IPv4 address, "+a,b,c))},
hU(a,b,c,d,e){var s,r,q,p,o,n,m,l,k="invalid character"
for(s=d.$flags|0,r=b,q=r,p=0,o=0;;){n=q>=c?0:a.charCodeAt(q)
m=n^48
if(m<=9){if(o!==0||q===r){o=o*10+m
if(o<=255){++q
continue}A.c2("each part must be in the range 0..255",a,r)}A.c2("parts must not have leading zeros",a,r)}if(q===r){if(q===c)break
A.c2(k,a,q)}l=p+1
s&2&&A.K(d)
d[e+p]=o
if(n===46){if(l<4){++q
p=l
r=q
o=0
continue}break}if(q===c){if(l===4)return
break}A.c2(k,a,q)
p=l}A.c2("IPv4 address should contain exactly 4 parts",a,q)},
hV(a,b,c){var s
if(b===c)throw A.a(A.y("Empty IP address",a,b))
if(a.charCodeAt(b)===118){s=A.hW(a,b,c)
if(s!=null)throw A.a(s)
return!1}A.f0(a,b,c)
return!0},
hW(a,b,c){var s,r,q,p,o="Missing hex-digit in IPvFuture address";++b
for(s=b;;s=r){if(s<c){r=s+1
q=a.charCodeAt(s)
if((q^48)<=9)continue
p=q|32
if(p>=97&&p<=102)continue
if(q===46){if(r-1===b)return new A.O(o,a,r)
s=r
break}return new A.O("Unexpected character",a,r-1)}if(s-1===b)return new A.O(o,a,s)
return new A.O("Missing '.' in IPvFuture address",a,s)}if(s===c)return new A.O("Missing address in IPvFuture address, host, cursor",null,null)
for(;;){if((u.f.charCodeAt(a.charCodeAt(s))&16)!==0){++s
if(s<c)continue
return null}return new A.O("Invalid IPvFuture address character",a,s)}},
f0(a0,a1,a2){var s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,c,b="an address must contain at most 8 parts",a=new A.cO(a0)
if(a2-a1<2)a.$2("address is too short",null)
s=new Uint8Array(16)
r=-1
q=0
if(a0.charCodeAt(a1)===58)if(a0.charCodeAt(a1+1)===58){p=a1+2
o=p
r=0
q=1}else{a.$2("invalid start colon",a1)
p=a1
o=p}else{p=a1
o=p}for(n=0,m=!0;;){l=p>=a2?0:a0.charCodeAt(p)
A:{k=l^48
if(k<=9)j=k
else{i=l|32
if(i>=97&&i<=102)j=i-87
else break A
m=!1}if(p<o+4){n=n*16+j;++p
continue}a.$2("an IPv6 part can contain a maximum of 4 hex digits",o)}if(p>o){if(l===46){if(m){if(q<=6){A.hU(a0,o,a2,s,q*2)
q+=2
p=a2
break}a.$2(b,o)}break}h=q*2
s[h]=B.b.a9(n,8)
s[h+1]=n&255;++q
if(l===58){if(q<8){++p
o=p
n=0
m=!0
continue}a.$2(b,p)}break}if(l===58){if(r<0){g=q+1;++p
r=q
q=g
o=p
continue}a.$2("only one wildcard `::` is allowed",p)}if(r!==q-1)a.$2("missing part",p)
break}if(p<a2)a.$2("invalid character",p)
if(q<8){if(r<0)a.$2("an address without a wildcard must contain exactly 8 parts",a2)
f=r+1
e=q-f
if(e>0){d=f*2
c=16-e*2
B.m.b7(s,c,16,s,d)
B.m.bO(s,d,c,0)}}return s},
ef(a,b,c,d,e,f,g){return new A.bo(a,b,c,d,e,f,g)},
fc(a){if(a==="http")return 80
if(a==="https")return 443
return 0},
az(a,b,c){throw A.a(A.y(c,a,b))},
ir(a,b){if(a!=null&&a===A.fc(b))return null
return a},
ip(a,b,c,d){var s,r,q,p,o,n,m,l
if(b===c)return""
if(a.charCodeAt(b)===91){s=c-1
if(a.charCodeAt(s)!==93)A.az(a,b,"Missing end `]` to match `[` in host")
r=b+1
q=""
if(a.charCodeAt(r)!==118){p=A.il(a,r,s)
if(p<s){o=p+1
q=A.fh(a,B.a.u(a,"25",o)?p+3:o,s,"%25")}s=p}n=A.hV(a,r,s)
m=B.a.i(a,r,s)
return"["+(n?m.toLowerCase():m)+q+"]"}for(l=b;l<c;++l)if(a.charCodeAt(l)===58){s=B.a.X(a,"%",b)
s=s>=b&&s<c?s:c
if(s<c){o=s+1
q=A.fh(a,B.a.u(a,"25",o)?s+3:o,c,"%25")}else q=""
A.f0(a,b,s)
return"["+B.a.i(a,b,s)+q+"]"}return A.ix(a,b,c)},
il(a,b,c){var s=B.a.X(a,"%",b)
return s>=b&&s<c?s:c},
fh(a,b,c,d){var s,r,q,p,o,n,m,l,k,j,i=d!==""?new A.A(d):null
for(s=b,r=s,q=!0;s<c;){p=a.charCodeAt(s)
if(p===37){o=A.ei(a,s,!0)
n=o==null
if(n&&q){s+=3
continue}if(i==null)i=new A.A("")
m=i.a+=B.a.i(a,r,s)
if(n)o=B.a.i(a,s,s+3)
else if(o==="%")A.az(a,s,"ZoneID should not contain % anymore")
i.a=m+o
s+=3
r=s
q=!0}else if(p<127&&(u.f.charCodeAt(p)&1)!==0){if(q&&65<=p&&90>=p){if(i==null)i=new A.A("")
if(r<s){i.a+=B.a.i(a,r,s)
r=s}q=!1}++s}else{l=1
if((p&64512)===55296&&s+1<c){k=a.charCodeAt(s+1)
if((k&64512)===56320){p=65536+((p&1023)<<10)+(k&1023)
l=2}}j=B.a.i(a,r,s)
if(i==null){i=new A.A("")
n=i}else n=i
n.a+=j
m=A.eg(p)
n.a+=m
s+=l
r=s}}if(i==null)return B.a.i(a,b,c)
if(r<c){j=B.a.i(a,r,c)
i.a+=j}n=i.a
return n.charCodeAt(0)==0?n:n},
ix(a,b,c){var s,r,q,p,o,n,m,l,k,j,i,h=u.f
for(s=b,r=s,q=null,p=!0;s<c;){o=a.charCodeAt(s)
if(o===37){n=A.ei(a,s,!0)
m=n==null
if(m&&p){s+=3
continue}if(q==null)q=new A.A("")
l=B.a.i(a,r,s)
if(!p)l=l.toLowerCase()
k=q.a+=l
j=3
if(m)n=B.a.i(a,s,s+3)
else if(n==="%"){n="%25"
j=1}q.a=k+n
s+=j
r=s
p=!0}else if(o<127&&(h.charCodeAt(o)&32)!==0){if(p&&65<=o&&90>=o){if(q==null)q=new A.A("")
if(r<s){q.a+=B.a.i(a,r,s)
r=s}p=!1}++s}else if(o<=93&&(h.charCodeAt(o)&1024)!==0)A.az(a,s,"Invalid character")
else{j=1
if((o&64512)===55296&&s+1<c){i=a.charCodeAt(s+1)
if((i&64512)===56320){o=65536+((o&1023)<<10)+(i&1023)
j=2}}l=B.a.i(a,r,s)
if(!p)l=l.toLowerCase()
if(q==null){q=new A.A("")
m=q}else m=q
m.a+=l
k=A.eg(o)
m.a+=k
s+=j
r=s}}if(q==null)return B.a.i(a,b,c)
if(r<c){l=B.a.i(a,r,c)
if(!p)l=l.toLowerCase()
q.a+=l}m=q.a
return m.charCodeAt(0)==0?m:m},
iu(a,b,c){var s,r,q
if(b===c)return""
if(!A.fe(a.charCodeAt(b)))A.az(a,b,"Scheme not starting with alphabetic character")
for(s=b,r=!1;s<c;++s){q=a.charCodeAt(s)
if(!(q<128&&(u.f.charCodeAt(q)&8)!==0))A.az(a,s,"Illegal scheme character")
if(65<=q&&q<=90)r=!0}a=B.a.i(a,b,c)
return A.ik(r?a.toLowerCase():a)},
ik(a){if(a==="http")return"http"
if(a==="file")return"file"
if(a==="https")return"https"
if(a==="package")return"package"
return a},
iv(a,b,c){return A.bp(a,b,c,16,!1,!1)},
iq(a,b,c,d,e,f){var s,r=e==="file",q=r||f
if(a==null)return r?"/":""
else s=A.bp(a,b,c,128,!0,!0)
if(s.length===0){if(r)return"/"}else if(q&&!B.a.v(s,"/"))s="/"+s
return A.iw(s,e,f)},
iw(a,b,c){var s=b.length===0
if(s&&!c&&!B.a.v(a,"/")&&!B.a.v(a,"\\"))return A.iy(a,!s||c)
return A.iz(a)},
eh(a,b,c,d){if(a!=null){if(d!=null)throw A.a(A.M("Both query and queryParameters specified",null))
return A.bp(a,b,c,256,!0,!1)}if(d==null)return null
return A.is(d)},
it(a){var s={},r=new A.A("")
s.a=""
a.F(0,new A.dn(new A.dp(s,r)))
s=r.a
return s.charCodeAt(0)==0?s:s},
io(a,b,c){return A.bp(a,b,c,256,!0,!1)},
ei(a,b,c){var s,r,q,p,o,n=b+2
if(n>=a.length)return"%"
s=a.charCodeAt(b+1)
r=a.charCodeAt(n)
q=A.dK(s)
p=A.dK(r)
if(q<0||p<0)return"%"
o=q*16+p
if(o<127&&(u.f.charCodeAt(o)&1)!==0)return A.a1(c&&65<=o&&90>=o?(o|32)>>>0:o)
if(s>=97||r>=97)return B.a.i(a,b,b+3).toUpperCase()
return null},
eg(a){var s,r,q,p,o,n="0123456789ABCDEF"
if(a<=127){s=new Uint8Array(3)
s[0]=37
s[1]=n.charCodeAt(a>>>4)
s[2]=n.charCodeAt(a&15)}else{if(a>2047)if(a>65535){r=240
q=4}else{r=224
q=3}else{r=192
q=2}s=new Uint8Array(3*q)
for(p=0;--q,q>=0;r=128){o=B.b.bE(a,6*q)&63|r
s[p]=37
s[p+1]=n.charCodeAt(o>>>4)
s[p+2]=n.charCodeAt(o&15)
p+=3}}return A.eX(s,0,null)},
bp(a,b,c,d,e,f){var s=A.fg(a,b,c,d,e,f)
return s==null?B.a.i(a,b,c):s},
fg(a,b,c,d,e,f){var s,r,q,p,o,n,m,l,k,j=null,i=u.f
for(s=!e,r=b,q=r,p=j;r<c;){o=a.charCodeAt(r)
if(o<127&&(i.charCodeAt(o)&d)!==0)++r
else{n=1
if(o===37){m=A.ei(a,r,!1)
if(m==null){r+=3
continue}if("%"===m)m="%25"
else n=3}else if(o===92&&f)m="/"
else if(s&&o<=93&&(i.charCodeAt(o)&1024)!==0){A.az(a,r,"Invalid character")
n=j
m=n}else{if((o&64512)===55296){l=r+1
if(l<c){k=a.charCodeAt(l)
if((k&64512)===56320){o=65536+((o&1023)<<10)+(k&1023)
n=2}}}m=A.eg(o)}if(p==null){p=new A.A("")
l=p}else l=p
l.a=(l.a+=B.a.i(a,q,r))+m
r+=n
q=r}}if(p==null)return j
if(q<c){s=B.a.i(a,q,c)
p.a+=s}s=p.a
return s.charCodeAt(0)==0?s:s},
ff(a){if(B.a.v(a,"."))return!0
return B.a.aR(a,"/.")!==-1},
iz(a){var s,r,q,p,o,n
if(!A.ff(a))return a
s=A.j([],t.s)
for(r=a.split("/"),q=r.length,p=!1,o=0;o<q;++o){n=r[o]
if(n===".."){if(s.length!==0){s.pop()
if(s.length===0)s.push("")}p=!0}else{p="."===n
if(!p)s.push(n)}}if(p)s.push("")
return B.c.aV(s,"/")},
iy(a,b){var s,r,q,p,o,n
if(!A.ff(a))return!b?A.fd(a):a
s=A.j([],t.s)
for(r=a.split("/"),q=r.length,p=!1,o=0;o<q;++o){n=r[o]
if(".."===n){if(s.length!==0&&B.c.gaW(s)!=="..")s.pop()
else s.push("..")
p=!0}else{p="."===n
if(!p)s.push(n.length===0&&s.length===0?"./":n)}}if(s.length===0)return"./"
if(p)s.push("")
if(!b)s[0]=A.fd(s[0])
return B.c.aV(s,"/")},
fd(a){var s,r,q=a.length
if(q>=2&&A.fe(a.charCodeAt(0)))for(s=1;s<q;++s){r=a.charCodeAt(s)
if(r===58)return B.a.i(a,0,s)+"%3A"+B.a.I(a,s+1)
if(r>127||(u.f.charCodeAt(r)&8)===0)break}return a},
im(a,b){var s,r,q
for(s=0,r=0;r<2;++r){q=a.charCodeAt(b+r)
if(48<=q&&q<=57)s=s*16+q-48
else{q|=32
if(97<=q&&q<=102)s=s*16+q-87
else throw A.a(A.M("Invalid URL encoding",null))}}return s},
ej(a,b,c,d,e){var s,r,q,p,o=b
for(;;){if(!(o<c)){s=!0
break}r=a.charCodeAt(o)
q=!0
if(r<=127)if(r!==37)q=r===43
if(q){s=!1
break}++o}if(s)if(B.d===d)return B.a.i(a,b,c)
else p=new A.bz(B.a.i(a,b,c))
else{p=A.j([],t.t)
for(q=a.length,o=b;o<c;++o){r=a.charCodeAt(o)
if(r>127)throw A.a(A.M("Illegal percent encoding in URI",null))
if(r===37){if(o+3>q)throw A.a(A.M("Truncated URI",null))
p.push(A.im(a,o+1))
o+=2}else if(r===43)p.push(32)
else p.push(r)}}return B.ag.ab(p)},
fe(a){var s=a|32
return 97<=s&&s<=122},
f_(a,b,c){var s,r,q,p,o,n,m,l,k="Invalid MIME type",j=A.j([b-1],t.t)
for(s=a.length,r=b,q=-1,p=null;r<s;++r){p=a.charCodeAt(r)
if(p===44||p===59)break
if(p===47){if(q<0){q=r
continue}throw A.a(A.y(k,a,r))}}if(q<0&&r>b)throw A.a(A.y(k,a,r))
while(p!==44){j.push(r);++r
for(o=-1;r<s;++r){p=a.charCodeAt(r)
if(p===61){if(o<0)o=r}else if(p===59||p===44)break}if(o>=0)j.push(o)
else{n=B.c.gaW(j)
if(p!==44||r!==n+7||!B.a.u(a,"base64",n+1))throw A.a(A.y("Expecting '='",a,r))
break}}j.push(r)
m=r+1
if((j.length&1)===1)a=B.o.bW(a,m,s)
else{l=A.fg(a,m,s,256,!0,!1)
if(l!=null)a=B.a.H(a,m,s,l)}return new A.cN(a,j,c)},
fD(a,b,c,d,e){var s,r,q
for(s=b;s<c;++s){r=a.charCodeAt(s)^96
if(r>95)r=31
q='\xe1\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\xe1\xe1\xe1\x01\xe1\xe1\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\xe1\xe3\xe1\xe1\x01\xe1\x01\xe1\xcd\x01\xe1\x01\x01\x01\x01\x01\x01\x01\x01\x0e\x03\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01"\x01\xe1\x01\xe1\xac\xe1\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\xe1\xe1\xe1\x01\xe1\xe1\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\xe1\xea\xe1\xe1\x01\xe1\x01\xe1\xcd\x01\xe1\x01\x01\x01\x01\x01\x01\x01\x01\x01\n\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01"\x01\xe1\x01\xe1\xac\xeb\x8b\x8b\x8b\x8b\x8b\x8b\x8b\x8b\x8b\x8b\x8b\x8b\x8b\x8b\x8b\x8b\x8b\x8b\x8b\x8b\x8b\x8b\x8b\x8b\x8b\x8b\xeb\xeb\xeb\x8b\xeb\xeb\x8b\x8b\x8b\x8b\x8b\x8b\x8b\x8b\x8b\x8b\x8b\x8b\x8b\x8b\x8b\x8b\x8b\x8b\x8b\x8b\x8b\x8b\x8b\x8b\x8b\x8b\xeb\x83\xeb\xeb\x8b\xeb\x8b\xeb\xcd\x8b\xeb\x8b\x8b\x8b\x8b\x8b\x8b\x8b\x8b\x92\x83\x8b\x8b\x8b\x8b\x8b\x8b\x8b\x8b\x8b\x8b\xeb\x8b\xeb\x8b\xeb\xac\xeb\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\xeb\xeb\xeb\v\xeb\xeb\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\xebD\xeb\xeb\v\xeb\v\xeb\xcd\v\xeb\v\v\v\v\v\v\v\v\x12D\v\v\v\v\v\v\v\v\v\v\xeb\v\xeb\v\xeb\xac\xe5\x05\x05\x05\x05\x05\x05\x05\x05\x05\x05\x05\x05\x05\x05\x05\x05\x05\x05\x05\x05\x05\x05\x05\x05\x05\x05\xe5\xe5\xe5\x05\xe5D\xe5\xe5\xe5\xe5\xe5\xe5\xe5\xe5\xe5\xe5\xe5\xe5\xe5\xe5\xe5\xe5\xe5\xe5\xe5\xe5\xe5\xe5\xe5\xe5\xe5\xe5\xe8\x8a\xe5\xe5\x05\xe5\x05\xe5\xcd\x05\xe5\x05\x05\x05\x05\x05\x05\x05\x05\x05\x8a\x05\x05\x05\x05\x05\x05\x05\x05\x05\x05f\x05\xe5\x05\xe5\xac\xe5\x05\x05\x05\x05\x05\x05\x05\x05\x05\x05\x05\x05\x05\x05\x05\x05\x05\x05\x05\x05\x05\x05\x05\x05\x05\x05\xe5\xe5\xe5\x05\xe5D\xe5\xe5\xe5\xe5\xe5\xe5\xe5\xe5\xe5\xe5\xe5\xe5\xe5\xe5\xe5\xe5\xe5\xe5\xe5\xe5\xe5\xe5\xe5\xe5\xe5\xe5\xe5\x8a\xe5\xe5\x05\xe5\x05\xe5\xcd\x05\xe5\x05\x05\x05\x05\x05\x05\x05\x05\x05\x8a\x05\x05\x05\x05\x05\x05\x05\x05\x05\x05f\x05\xe5\x05\xe5\xac\xe7\xe7\xe7\xe7\xe7\xe7\xe7\xe7\xe7\xe7\xe7\xe7\xe7\xe7\xe7\xe7\xe7\xe7\xe7\xe7\xe7\xe7\xe7\xe7\xe7\xe7\xe7\xe7\xe7\xe7\xe7\xe7D\xe7\xe7\xe7\xe7\xe7\xe7\xe7\xe7\xe7\xe7\xe7\xe7\xe7\xe7\xe7\xe7\xe7\xe7\xe7\xe7\xe7\xe7\xe7\xe7\xe7\xe7\xe7\x8a\xe7\xe7\xe7\xe7\xe7\xe7\xcd\xe7\xe7\xe7\xe7\xe7\xe7\xe7\xe7\xe7\xe7\xe7\x8a\xe7\x07\x07\x07\x07\x07\x07\x07\x07\x07\xe7\xe7\xe7\xe7\xe7\xac\xe7\xe7\xe7\xe7\xe7\xe7\xe7\xe7\xe7\xe7\xe7\xe7\xe7\xe7\xe7\xe7\xe7\xe7\xe7\xe7\xe7\xe7\xe7\xe7\xe7\xe7\xe7\xe7\xe7\xe7\xe7\xe7D\xe7\xe7\xe7\xe7\xe7\xe7\xe7\xe7\xe7\xe7\xe7\xe7\xe7\xe7\xe7\xe7\xe7\xe7\xe7\xe7\xe7\xe7\xe7\xe7\xe7\xe7\xe7\x8a\xe7\xe7\xe7\xe7\xe7\xe7\xcd\xe7\xe7\xe7\xe7\xe7\xe7\xe7\xe7\xe7\xe7\xe7\x8a\x07\x07\x07\x07\x07\x07\x07\x07\x07\x07\xe7\xe7\xe7\xe7\xe7\xac\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\x05\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\xeb\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\xeb\xeb\xeb\v\xeb\xeb\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\xeb\xea\xeb\xeb\v\xeb\v\xeb\xcd\v\xeb\v\v\v\v\v\v\v\v\x10\xea\v\v\v\v\v\v\v\v\v\v\xeb\v\xeb\v\xeb\xac\xeb\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\xeb\xeb\xeb\v\xeb\xeb\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\xeb\xea\xeb\xeb\v\xeb\v\xeb\xcd\v\xeb\v\v\v\v\v\v\v\v\x12\n\v\v\v\v\v\v\v\v\v\v\xeb\v\xeb\v\xeb\xac\xeb\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\xeb\xeb\xeb\v\xeb\xeb\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\xeb\xea\xeb\xeb\v\xeb\v\xeb\xcd\v\xeb\v\v\v\v\v\v\v\v\v\n\v\v\v\v\v\v\v\v\v\v\xeb\v\xeb\v\xeb\xac\xec\f\f\f\f\f\f\f\f\f\f\f\f\f\f\f\f\f\f\f\f\f\f\f\f\f\f\xec\xec\xec\f\xec\xec\f\f\f\f\f\f\f\f\f\f\f\f\f\f\f\f\f\f\f\f\f\f\f\f\f\f\xec\xec\xec\xec\f\xec\f\xec\xcd\f\xec\f\f\f\f\f\f\f\f\f\xec\f\f\f\f\f\f\f\f\f\f\xec\f\xec\f\xec\f\xed\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\xed\xed\xed\r\xed\xed\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\xed\xed\xed\xed\r\xed\r\xed\xed\r\xed\r\r\r\r\r\r\r\r\r\xed\r\r\r\r\r\r\r\r\r\r\xed\r\xed\r\xed\r\xe1\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\xe1\xe1\xe1\x01\xe1\xe1\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\xe1\xea\xe1\xe1\x01\xe1\x01\xe1\xcd\x01\xe1\x01\x01\x01\x01\x01\x01\x01\x01\x0f\xea\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01"\x01\xe1\x01\xe1\xac\xe1\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\xe1\xe1\xe1\x01\xe1\xe1\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01\xe1\xe9\xe1\xe1\x01\xe1\x01\xe1\xcd\x01\xe1\x01\x01\x01\x01\x01\x01\x01\x01\x01\t\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01"\x01\xe1\x01\xe1\xac\xeb\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\xeb\xeb\xeb\v\xeb\xeb\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\xeb\xea\xeb\xeb\v\xeb\v\xeb\xcd\v\xeb\v\v\v\v\v\v\v\v\x11\xea\v\v\v\v\v\v\v\v\v\v\xeb\v\xeb\v\xeb\xac\xeb\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\xeb\xeb\xeb\v\xeb\xeb\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\xeb\xe9\xeb\xeb\v\xeb\v\xeb\xcd\v\xeb\v\v\v\v\v\v\v\v\v\t\v\v\v\v\v\v\v\v\v\v\xeb\v\xeb\v\xeb\xac\xeb\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\xeb\xeb\xeb\v\xeb\xeb\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\xeb\xea\xeb\xeb\v\xeb\v\xeb\xcd\v\xeb\v\v\v\v\v\v\v\v\x13\xea\v\v\v\v\v\v\v\v\v\v\xeb\v\xeb\v\xeb\xac\xeb\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\xeb\xeb\xeb\v\xeb\xeb\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\v\xeb\xea\xeb\xeb\v\xeb\v\xeb\xcd\v\xeb\v\v\v\v\v\v\v\v\v\xea\v\v\v\v\v\v\v\v\v\v\xeb\v\xeb\v\xeb\xac\xf5\x15\x15\x15\x15\x15\x15\x15\x15\x15\x15\x15\x15\x15\x15\x15\x15\x15\x15\x15\x15\x15\x15\x15\x15\x15\x15\xf5\xf5\xf5\xf5\xf5\xf5\xf5\xf5\xf5\xf5\xf5\xf5\xf5\xf5\xf5\xf5\xf5\xf5\xf5\xf5\xf5\xf5\xf5\xf5\xf5\xf5\xf5\xf5\xf5\xf5\xf5\xf5\xf5\xf5\xf5\xf5\xf5\xf5\xf5\xf5\xf5\xf5\xf5\xf5\xf5\xf5\xf5\xf5\xf5\xf5\xf5\xf5\xf5\xf5\xf5\xf5\xf5\xf5\xf5\xf5\xf5\xf5\xf5\xf5\xf5\xf5\xf5\xf5\xf5\xf5\x15\x15\x15\x15\x15\x15\x15\x15\x15\x15\x15\x15\x15\x15\x15\x15\x15\x15\x15\x15\x15\x15\x15\x15\x15\x15\xf5\xf5\xf5\xf5\xf5\xf5\xf5\xf5\xf5\xf5\xf5\xf5\xf5\xf5\xf5\xf5\xf5\xf5\xf5\xf5\xf5\xf5\xf5\xf5\xf5\xf5\xf5\xf5\xf5\xf5\xf5\xf5\xf5\xf5\xf5\xf5\xf5\xf5\xf5\xf5\xf5\xf5\xf5\xf5\xf5\xf5\xf5\xf5\x15\xf5\x15\x15\xf5\x15\x15\x15\x15\x15\x15\x15\x15\x15\x15\xf5\xf5\xf5\xf5\xf5\xf5'.charCodeAt(d*96+r)
d=q&31
e[q>>>5]=s}return d},
dq:function dq(a){this.a=a},
d_:function d_(){},
l:function l(){},
bw:function bw(a){this.a=a},
R:function R(){},
H:function H(a,b,c,d){var _=this
_.a=a
_.b=b
_.c=c
_.d=d},
b3:function b3(a,b,c,d,e,f){var _=this
_.e=a
_.f=b
_.a=c
_.b=d
_.c=e
_.d=f},
bD:function bD(a,b,c,d,e){var _=this
_.f=a
_.a=b
_.b=c
_.c=d
_.d=e},
b8:function b8(a){this.a=a},
bY:function bY(a){this.a=a},
b7:function b7(a){this.a=a},
bB:function bB(a){this.a=a},
bT:function bT(){},
b6:function b6(){},
d0:function d0(a){this.a=a},
O:function O(a,b,c){this.a=a
this.b=b
this.c=c},
q:function q(){},
r:function r(){},
i:function i(){},
ci:function ci(){},
A:function A(a){this.a=a},
cP:function cP(a){this.a=a},
cO:function cO(a){this.a=a},
bo:function bo(a,b,c,d,e,f,g){var _=this
_.a=a
_.b=b
_.c=c
_.d=d
_.e=e
_.f=f
_.r=g
_.z=_.y=_.w=$},
dp:function dp(a,b){this.a=a
this.b=b},
dn:function dn(a){this.a=a},
cN:function cN(a,b,c){this.a=a
this.b=b
this.c=c},
cg:function cg(a,b,c,d,e,f,g,h){var _=this
_.a=a
_.b=b
_.c=c
_.d=d
_.e=e
_.f=f
_.r=g
_.w=h
_.x=null},
c7:function c7(a,b,c,d,e,f,g){var _=this
_.a=a
_.b=b
_.c=c
_.d=d
_.e=e
_.f=f
_.r=g
_.z=_.y=_.w=$},
hA(a,b){var s,r,q,p,o
if(b.length===0)return!1
s=b.split(".")
r=v.G
for(q=s.length,p=0;p<q;++p,r=o){o=r[s[p]]
A.fn(o)
if(o==null)return!1}return a instanceof t.g.a(r)},
cF:function cF(a){this.a=a},
U(a){var s
if(typeof a=="function")throw A.a(A.M("Attempting to rewrap a JS function.",null))
s=function(b,c){return function(d){return b(c,d,arguments.length)}}(A.iN,a)
s[$.dZ()]=a
return s},
iM(a){return a.$0()},
iN(a,b,c){if(c>=1)return a.$1(b)
return a.$0()},
dW(a,b){var s=new A.w($.v,b.j("w<0>")),r=new A.b9(s,b.j("b9<0>"))
a.then(A.aE(new A.dX(r),1),A.aE(new A.dY(r),1))
return s},
dX:function dX(a){this.a=a},
dY:function dY(a){this.a=a},
n:function n(a,b){this.a=a
this.b=b},
ht(a){var s,r,q,p,o,n,m,l,k="enclosedBy"
if(a.k(0,k)!=null){s=t.a.a(a.k(0,k))
r=new A.cs(A.en(s.k(0,"name")),B.l[A.el(s.k(0,"kind"))],A.en(s.k(0,"href")))}else r=null
q=a.k(0,"name")
p=a.k(0,"qualifiedName")
o=A.em(a.k(0,"packageRank"))
if(o==null)o=0
n=a.k(0,"href")
m=B.l[A.el(a.k(0,"kind"))]
l=A.em(a.k(0,"overriddenDepth"))
if(l==null)l=0
return new A.x(q,p,o,m,n,l,a.k(0,"desc"),r)},
B:function B(a,b){this.a=a
this.b=b},
cv:function cv(a){this.a=a},
cy:function cy(a,b){this.a=a
this.b=b},
cw:function cw(){},
cx:function cx(){},
x:function x(a,b,c,d,e,f,g,h){var _=this
_.a=a
_.b=b
_.c=c
_.d=d
_.e=e
_.f=f
_.r=g
_.w=h},
cs:function cs(a,b,c){this.a=a
this.b=b
this.c=c},
cH:function cH(a){this.a=a},
jH(){var s,r,q,p,o,n,m=v.G,l=m.document.querySelectorAll("pre:has(> code)")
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
p.addEventListener("click",A.U(new A.dP(r,q,n,p)))
q.insertBefore(p,q.firstChild)}},
dP:function dP(a,b,c,d){var _=this
_.a=a
_.b=b
_.c=c
_.d=d},
dO:function dO(a,b,c){this.a=a
this.b=b
this.c=c},
jF(){var s=v.G,r=s.document.getElementById("search-box"),q=s.document.getElementById("search-body"),p=s.document.getElementById("search-sidebar")
A.dW(s.window.fetch($.bv()+"index.json"),t.m).aZ(new A.dR(new A.dS(r,q,p),r,q,p),t.P)},
ec(a){var s=A.j([],t.O),r=A.j([],t.M)
return new A.dd(a,A.c3(v.G.window.location.href,0,null),s,r)},
iP(a,b){var s,r,q,p,o,n,m,l,k,j=A.Z(),i=b.e
if(i==null)i=""
j.setAttribute("data-href",i)
j.classList.add("tt-suggestion")
s=A.eJ()
s.classList.add("tt-suggestion-title")
A.ek(s,b.a+" "+b.d.h(0).toLowerCase(),a)
j.appendChild(s)
r=b.w
i=r!=null
if(i){q=A.eJ()
q.classList.add("tt-suggestion-container")
p=v.G
q.appendChild(p.document.createTextNode("(in "))
A.ek(q,r.a,a)
q.appendChild(p.document.createTextNode(")"))
j.appendChild(q)}o=b.r
if(o!=null&&o.length!==0){p=v.G
n=p.document.createElement("textarea")
n.innerHTML=o
m=n.value
n=p.document.createElement("blockquote")
n.classList.add("one-line-description")
n.setAttribute("title",m)
A.ek(n,m,a)
j.appendChild(n)}j.addEventListener("mousedown",A.U(new A.dz()))
j.addEventListener("click",A.U(new A.dA(b)))
if(i){i=r.a
p=r.b.h(0)
m=r.c
l=A.Z()
l.classList.add("tt-container")
n=v.G.document.createElement("p")
n.textContent="Results from "
n.classList.add("tt-container-text")
k=A.e0()
k.setAttribute("href",m)
k.textContent=i+" "+p
n.appendChild(k)
l.appendChild(n)
A.je(l,j)}return j},
je(a,b){var s,r=a.innerHTML
if(r.length===0)return
s=$.a7.k(0,r)
if(s!=null)s.appendChild(b)
else{a.appendChild(b)
$.a7.q(0,r,a)}},
ek(a,b,c){var s,r,q,p,o,n,m
for(s=c.ba(0,b),r=s.length,q=v.G,p=0;p<s.length;s.length===r||(0,A.cl)(s),++p){o=s[p]
n=o.b
if(o.a){m=q.document.createElement("strong")
m.classList.add("tt-highlight")
m.textContent=n
a.appendChild(m)}else a.appendChild(q.document.createTextNode(n))}},
dB:function dB(){},
dS:function dS(a,b,c){this.a=a
this.b=b
this.c=c},
dR:function dR(a,b,c,d){var _=this
_.a=a
_.b=b
_.c=c
_.d=d},
dd:function dd(a,b,c,d){var _=this
_.a=a
_.b=b
_.e=_.d=_.c=$
_.f=null
_.r=""
_.w=c
_.x=d
_.y=-1},
de:function de(a){this.a=a},
df:function df(a,b){this.a=a
this.b=b},
dg:function dg(a,b){this.a=a
this.b=b},
dh:function dh(a,b){this.a=a
this.b=b},
di:function di(a,b){this.a=a
this.b=b},
dz:function dz(){},
dA:function dA(a){this.a=a},
iX(){var s=v.G,r=s.document.getElementById("sidenav-left-toggle"),q=s.document.querySelector(".sidebar-offcanvas-left"),p=s.document.getElementById("overlay-under-drawer"),o=A.U(new A.dC(q,p))
if(p!=null)p.addEventListener("click",o)
if(r!=null)r.addEventListener("click",o)},
iW(){var s,r,q,p,o=v.G,n=o.document.body
if(n==null)return
s=n.getAttribute("data-using-base-href")
if(s==null)return
if(s!=="true"){r=n.getAttribute("data-base-href")
if(r==null)return
q=r}else q=""
p=o.document.getElementById("dartdoc-main-content")
if(p==null)return
A.fA(q,p.getAttribute("data-above-sidebar"),o.document.getElementById("dartdoc-sidebar-left-content"))
A.fA(q,p.getAttribute("data-below-sidebar"),o.document.getElementById("dartdoc-sidebar-right"))},
fA(a,b,c){if(b==null||b.length===0||c==null)return
A.dW(v.G.window.fetch(a+b),t.m).aZ(new A.dD(c,a),t.P)},
fF(a,b){var s,r,q,p,o,n=A.hA(b,"HTMLAnchorElement")
if(n){n=b.attributes.getNamedItem("href")
s=n==null?null:n.value
if(s==null)return
r=A.hX(s)
if(r!=null&&!r.gaU())b.href=a+s}q=b.childNodes
for(p=0;p<q.length;++p){o=q.item(p)
if(o!=null)A.fF(a,o)}},
dC:function dC(a,b){this.a=a
this.b=b},
dD:function dD(a,b){this.a=a
this.b=b},
jG(){var s,r,q,p=v.G,o=p.document.body
if(o==null)return
s=p.document.getElementById("theme-button")
if(s==null)s=A.fm(s)
r=new A.dT(o)
s.addEventListener("click",A.U(new A.dQ(o,r)))
q=p.window.localStorage.getItem("colorTheme")
if(q!=null)r.$1(q==="true")},
dT:function dT(a){this.a=a},
dQ:function dQ(a,b){this.a=a
this.b=b},
fR(a){return v.mangledGlobalNames[a]},
jR(a){if(typeof dartPrint=="function"){dartPrint(a)
return}if(typeof console=="object"&&typeof console.log!="undefined"){console.log(a)
return}if(typeof print=="function"){print(a)
return}throw"Unable to print message: "+String(a)},
jU(a){throw A.u(A.eL(a),new Error())},
cm(){throw A.u(A.eL(""),new Error())},
Z(){return v.G.document.createElement("div")},
e0(){return v.G.document.createElement("a")},
eJ(){return v.G.document.createElement("span")},
jP(){A.iW()
A.iX()
A.jF()
var s=v.G.hljs
if(s!=null)s.highlightAll()
A.jG()
A.jH()}},B={}
var w=[A,J,B]
var $={}
A.e3.prototype={}
J.bE.prototype={
E(a,b){return a===b},
gp(a){return A.bV(a)},
h(a){return"Instance of '"+A.bW(a)+"'"},
gt(a){return A.aj(A.eo(this))}}
J.bG.prototype={
h(a){return String(a)},
gp(a){return a?519018:218159},
gt(a){return A.aj(t.y)},
$ih:1,
$iaD:1}
J.aQ.prototype={
E(a,b){return null==b},
h(a){return"null"},
gp(a){return 0},
$ih:1,
$ir:1}
J.aT.prototype={$im:1}
J.a0.prototype={
gp(a){return A.hK(a)},
h(a){return String(a)}}
J.bU.prototype={}
J.au.prototype={}
J.a_.prototype={
h(a){var s=a[$.fT()]
if(s==null)s=a[$.dZ()]
if(s==null)return this.bc(a)
return"JavaScript function for "+J.ao(s)}}
J.aS.prototype={
gp(a){return 0},
h(a){return String(a)}}
J.aU.prototype={
gp(a){return 0},
h(a){return String(a)}}
J.o.prototype={
V(a,b){return new A.P(a,A.a6(a).j("@<1>").C(b).j("P<1,2>"))},
W(a){a.$flags&1&&A.K(a,"clear","clear")
a.length=0},
aV(a,b){var s,r=A.eO(a.length,"",!1,t.N)
for(s=0;s<a.length;++s)r[s]=A.k(a[s])
return r.join(b)},
bP(a,b,c){var s,r,q=a.length
for(s=b,r=0;r<q;++r){s=c.$2(s,a[r])
if(a.length!==q)throw A.a(A.ap(a))}return s},
bQ(a,b,c){return this.bP(a,b,c,t.z)},
D(a,b){return a[b]},
bb(a,b,c){var s=a.length
if(b>s)throw A.a(A.D(b,0,s,"start",null))
if(c==null)c=s
else if(c<b||c>s)throw A.a(A.D(c,b,s,"end",null))
if(b===c)return A.j([],A.a6(a))
return A.j(a.slice(b,c),A.a6(a))},
gaW(a){var s=a.length
if(s>0)return a[s-1]
throw A.a(A.hx())},
b9(a,b){var s,r,q,p,o
a.$flags&2&&A.K(a,"sort")
s=a.length
if(s<2)return
if(b==null)b=J.j1()
if(s===2){r=a[0]
q=a[1]
if(b.$2(r,q)>0){a[0]=q
a[1]=r}return}p=0
if(A.a6(a).c.b(null))for(o=0;o<a.length;++o)if(a[o]===void 0){a[o]=null;++p}a.sort(A.aE(b,2))
if(p>0)this.by(a,p)},
by(a,b){var s,r=a.length
for(;s=r-1,r>0;r=s)if(a[s]===null){a[s]=void 0;--b
if(b===0)break}},
h(a){return A.e2(a,"[","]")},
gA(a){return new J.X(a,a.length,A.a6(a).j("X<1>"))},
gp(a){return A.bV(a)},
gl(a){return a.length},
k(a,b){if(!(b>=0&&b<a.length))throw A.a(A.ev(a,b))
return a[b]},
q(a,b,c){a.$flags&2&&A.K(a)
if(!(b>=0&&b<a.length))throw A.a(A.ev(a,b))
a[b]=c},
$ic:1,
$if:1}
J.bF.prototype={
bX(a){var s,r,q
if(!Array.isArray(a))return null
s=a.$flags|0
if((s&4)!==0)r="const, "
else if((s&2)!==0)r="unmodifiable, "
else r=(s&1)!==0?"fixed, ":""
q="Instance of '"+A.bW(a)+"'"
if(r==="")return q
return q+" ("+r+"length: "+a.length+")"}}
J.cA.prototype={}
J.X.prototype={
gn(){var s=this.d
return s==null?this.$ti.c.a(s):s},
m(){var s,r=this,q=r.a,p=q.length
if(r.b!==p)throw A.a(A.cl(q))
s=r.c
if(s>=p){r.d=null
return!1}r.d=q[s]
r.c=s+1
return!0}}
J.aR.prototype={
aI(a,b){var s
if(a<b)return-1
else if(a>b)return 1
else if(a===b){if(a===0){s=this.gah(b)
if(this.gah(a)===s)return 0
if(this.gah(a))return-1
return 1}return 0}else if(isNaN(a)){if(isNaN(b))return 0
return 1}else return-1},
gah(a){return a===0?1/a<0:a<0},
h(a){if(a===0&&1/a<0)return"-0.0"
else return""+a},
gp(a){var s,r,q,p,o=a|0
if(a===o)return o&536870911
s=Math.abs(a)
r=Math.log(s)/0.6931471805599453|0
q=Math.pow(2,r)
p=s<1?s/q:q/s
return((p*9007199254740992|0)+(p*3542243181176521|0))*599197+r*1259&536870911},
Z(a,b){var s=a%b
if(s===0)return 0
if(s>0)return s
return s+b},
bF(a,b){return(a|0)===a?a/b|0:this.bG(a,b)},
bG(a,b){var s=a/b
if(s>=-2147483648&&s<=2147483647)return s|0
if(s>0){if(s!==1/0)return Math.floor(s)}else if(s>-1/0)return Math.ceil(s)
throw A.a(A.c0("Result of truncating division is "+A.k(s)+": "+A.k(a)+" ~/ "+b))},
a9(a,b){var s
if(a>0)s=this.aE(a,b)
else{s=b>31?31:b
s=a>>s>>>0}return s},
bE(a,b){if(0>b)throw A.a(A.jt(b))
return this.aE(a,b)},
aE(a,b){return b>31?0:a>>>b},
gt(a){return A.aj(t.H)},
$ip:1}
J.aP.prototype={
gt(a){return A.aj(t.S)},
$ih:1,
$ib:1}
J.bH.prototype={
gt(a){return A.aj(t.i)},
$ih:1}
J.ab.prototype={
H(a,b,c,d){var s=A.b4(b,c,a.length)
return a.substring(0,b)+d+a.substring(s)},
u(a,b,c){var s
if(c<0||c>a.length)throw A.a(A.D(c,0,a.length,null,null))
s=c+b.length
if(s>a.length)return!1
return b===a.substring(c,s)},
v(a,b){return this.u(a,b,0)},
i(a,b,c){return a.substring(b,A.b4(b,c,a.length))},
I(a,b){return this.i(a,b,null)},
b5(a,b){var s,r
if(0>=b)return""
if(b===1||a.length===0)return a
if(b!==b>>>0)throw A.a(B.x)
for(s=a,r="";;){if((b&1)===1)r=s+r
b=b>>>1
if(b===0)break
s+=s}return r},
X(a,b,c){var s
if(c<0||c>a.length)throw A.a(A.D(c,0,a.length,null,null))
s=a.indexOf(b,c)
return s},
aR(a,b){return this.X(a,b,0)},
M(a,b){return A.jT(a,b,0)},
aI(a,b){var s
if(a===b)s=0
else s=a<b?-1:1
return s},
h(a){return a},
gp(a){var s,r,q
for(s=a.length,r=0,q=0;q<s;++q){r=r+a.charCodeAt(q)&536870911
r=r+((r&524287)<<10)&536870911
r^=r>>6}r=r+((r&67108863)<<3)&536870911
r^=r>>11
return r+((r&16383)<<15)&536870911},
gt(a){return A.aj(t.N)},
gl(a){return a.length},
$ih:1,
$id:1}
A.a4.prototype={
gA(a){return new A.by(J.aH(this.gL()),A.V(this).j("by<1,2>"))},
gl(a){return J.cn(this.gL())},
D(a,b){return A.V(this).y[1].a(J.eB(this.gL(),b))},
h(a){return J.ao(this.gL())}}
A.by.prototype={
m(){return this.a.m()},
gn(){return this.$ti.y[1].a(this.a.gn())}}
A.a9.prototype={
gL(){return this.a}}
A.bb.prototype={$ic:1}
A.ba.prototype={
k(a,b){return this.$ti.y[1].a(J.ha(this.a,b))},
q(a,b,c){J.hb(this.a,b,this.$ti.c.a(c))},
$ic:1,
$if:1}
A.P.prototype={
V(a,b){return new A.P(this.a,this.$ti.j("@<1>").C(b).j("P<1,2>"))},
gL(){return this.a}}
A.bJ.prototype={
h(a){return"LateInitializationError: "+this.a}}
A.bz.prototype={
gl(a){return this.a.length},
k(a,b){return this.a.charCodeAt(b)}}
A.cI.prototype={}
A.c.prototype={}
A.I.prototype={
gA(a){var s=this
return new A.aq(s,s.gl(s),A.V(s).j("aq<I.E>"))}}
A.aq.prototype={
gn(){var s=this.d
return s==null?this.$ti.c.a(s):s},
m(){var s,r=this,q=r.a,p=J.ck(q),o=p.gl(q)
if(r.b!==o)throw A.a(A.ap(q))
s=r.c
if(s>=o){r.d=null
return!1}r.d=p.D(q,s);++r.c
return!0}}
A.ae.prototype={
gl(a){return J.cn(this.a)},
D(a,b){return this.b.$1(J.eB(this.a,b))}}
A.aO.prototype={}
A.c_.prototype={
q(a,b,c){throw A.a(A.c0("Cannot modify an unmodifiable list"))}}
A.av.prototype={}
A.bq.prototype={}
A.ag.prototype={$r:"+isMatch,text(1,2)",$s:1}
A.cf.prototype={$r:"+item,matchPosition(1,2)",$s:2}
A.aJ.prototype={
h(a){return A.e6(this)},
q(a,b,c){A.ho()},
$iz:1}
A.aL.prototype={
gl(a){return this.b.length},
gbr(){var s=this.$keys
if(s==null){s=Object.keys(this.a)
this.$keys=s}return s},
N(a){if("__proto__"===a)return!1
return this.a.hasOwnProperty(a)},
k(a,b){if(!this.N(b))return null
return this.b[this.a[b]]},
F(a,b){var s,r,q=this.gbr(),p=this.b
for(s=q.length,r=0;r<s;++r)b.$2(q[r],p[r])}}
A.cc.prototype={
gn(){var s=this.d
return s==null?this.$ti.c.a(s):s},
m(){var s=this,r=s.c
if(r>=s.b){s.d=null
return!1}s.d=s.a[r]
s.c=r+1
return!0}}
A.aK.prototype={}
A.aM.prototype={
gl(a){return this.b},
gA(a){var s,r=this,q=r.$keys
if(q==null){q=Object.keys(r.a)
r.$keys=q}s=q
return new A.cc(s,s.length,r.$ti.j("cc<1>"))},
M(a,b){if("__proto__"===b)return!1
return this.a.hasOwnProperty(b)}}
A.b5.prototype={}
A.cL.prototype={
B(a){var s,r,q=this,p=new RegExp(q.a).exec(a)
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
A.b2.prototype={
h(a){return"Null check operator used on a null value"}}
A.bI.prototype={
h(a){var s,r=this,q="NoSuchMethodError: method not found: '",p=r.b
if(p==null)return"NoSuchMethodError: "+r.a
s=r.c
if(s==null)return q+p+"' ("+r.a+")"
return q+p+"' on '"+s+"' ("+r.a+")"}}
A.bZ.prototype={
h(a){var s=this.a
return s.length===0?"Error":"Error: "+s}}
A.cG.prototype={
h(a){return"Throw of null ('"+(this.a===null?"null":"undefined")+"' from JavaScript)"}}
A.aN.prototype={}
A.bh.prototype={
h(a){var s,r=this.b
if(r!=null)return r
r=this.a
s=r!==null&&typeof r==="object"?r.stack:null
return this.b=s==null?"":s},
$ia2:1}
A.aa.prototype={
h(a){var s=this.constructor,r=s==null?null:s.name
return"Closure '"+A.fS(r==null?"unknown":r)+"'"},
gbZ(){return this},
$C:"$1",
$R:1,
$D:null}
A.cq.prototype={$C:"$0",$R:0}
A.cr.prototype={$C:"$2",$R:2}
A.cK.prototype={}
A.cJ.prototype={
h(a){var s=this.$static_name
if(s==null)return"Closure of unknown static method"
return"Closure '"+A.fS(s)+"'"}}
A.aI.prototype={
E(a,b){if(b==null)return!1
if(this===b)return!0
if(!(b instanceof A.aI))return!1
return this.$_target===b.$_target&&this.a===b.a},
gp(a){return(A.fN(this.a)^A.bV(this.$_target))>>>0},
h(a){return"Closure '"+this.$_name+"' of "+("Instance of '"+A.bW(this.a)+"'")}}
A.bX.prototype={
h(a){return"RuntimeError: "+this.a}}
A.ac.prototype={
gl(a){return this.a},
gO(){return new A.ad(this,A.V(this).j("ad<1>"))},
N(a){var s=this.b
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
return q}else return this.bU(b)},
bU(a){var s,r,q=this.d
if(q==null)return null
s=this.bo(q,a)
r=this.aT(s,a)
if(r<0)return null
return s[r].b},
q(a,b,c){var s,r,q,p,o,n,m=this
if(typeof b=="string"){s=m.b
m.an(s==null?m.b=m.a6():s,b,c)}else if(typeof b=="number"&&(b&0x3fffffff)===b){r=m.c
m.an(r==null?m.c=m.a6():r,b,c)}else{q=m.d
if(q==null)q=m.d=m.a6()
p=m.aS(b)
o=q[p]
if(o==null)q[p]=[m.a7(b,c)]
else{n=m.aT(o,b)
if(n>=0)o[n].b=c
else o.push(m.a7(b,c))}}},
W(a){var s=this
if(s.a>0){s.b=s.c=s.d=s.e=s.f=null
s.a=0
s.av()}},
F(a,b){var s=this,r=s.e,q=s.r
while(r!=null){b.$2(r.a,r.b)
if(q!==s.r)throw A.a(A.ap(s))
r=r.c}},
an(a,b,c){var s=a[b]
if(s==null)a[b]=this.a7(b,c)
else s.b=c},
av(){this.r=this.r+1&1073741823},
a7(a,b){var s=this,r=new A.cD(a,b)
if(s.e==null)s.e=s.f=r
else s.f=s.f.c=r;++s.a
s.av()
return r},
aS(a){return J.W(a)&1073741823},
bo(a,b){return a[this.aS(b)]},
aT(a,b){var s,r
if(a==null)return-1
s=a.length
for(r=0;r<s;++r)if(J.G(a[r].a,b))return r
return-1},
h(a){return A.e6(this)},
a6(){var s=Object.create(null)
s["<non-identifier-key>"]=s
delete s["<non-identifier-key>"]
return s}}
A.cD.prototype={}
A.ad.prototype={
gl(a){return this.a.a},
gA(a){var s=this.a
return new A.bK(s,s.r,s.e)}}
A.bK.prototype={
gn(){return this.d},
m(){var s,r=this,q=r.a
if(r.b!==q.r)throw A.a(A.ap(q))
s=r.c
if(s==null){r.d=null
return!1}else{r.d=s.a
r.c=s.c
return!0}}}
A.aW.prototype={
gl(a){return this.a.a},
gA(a){var s=this.a
return new A.aV(s,s.r,s.e)}}
A.aV.prototype={
gn(){return this.d},
m(){var s,r=this,q=r.a
if(r.b!==q.r)throw A.a(A.ap(q))
s=r.c
if(s==null){r.d=null
return!1}else{r.d=s.b
r.c=s.c
return!0}}}
A.dL.prototype={
$1(a){return this.a(a)},
$S:9}
A.dM.prototype={
$2(a,b){return this.a(a,b)},
$S:10}
A.dN.prototype={
$1(a){return this.a(a)},
$S:11}
A.bg.prototype={
h(a){return this.aG(!1)},
aG(a){var s,r,q,p,o,n=this.bm(),m=this.au(),l=(a?"Record ":"")+"("
for(s=n.length,r="",q=0;q<s;++q,r=", "){l+=r
p=n[q]
if(typeof p=="string")l=l+p+": "
o=m[q]
l=a?l+A.eS(o):l+A.k(o)}l+=")"
return l.charCodeAt(0)==0?l:l},
bm(){var s,r=this.$s
while($.dc.length<=r)$.dc.push(null)
s=$.dc[r]
if(s==null){s=this.bh()
$.dc[r]=s}return s},
bh(){var s,r,q,p=this.$r,o=p.indexOf("("),n=p.substring(1,o),m=p.substring(o),l=m==="()"?0:m.replace(/[^,]/g,"").length+1,k=A.j(new Array(l),t.f)
for(s=0;s<l;++s)k[s]=s
if(n!==""){r=n.split(",")
s=r.length
for(q=l;s>0;){--q;--s
k[q]=r[s]}}k=A.hF(k,!1,t.K)
k.$flags=3
return k}}
A.ce.prototype={
au(){return[this.a,this.b]},
E(a,b){if(b==null)return!1
return b instanceof A.ce&&this.$s===b.$s&&J.G(this.a,b.a)&&J.G(this.b,b.b)},
gp(a){return A.hI(this.$s,this.a,this.b,B.f)}}
A.cz.prototype={
h(a){return"RegExp/"+this.a+"/"+this.b.flags},
gbs(){var s=this,r=s.c
if(r!=null)return r
r=s.b
return s.c=A.eK(s.a,r.multiline,!r.ignoreCase,r.unicode,r.dotAll,"g")},
bl(a,b){var s,r=this.gbs()
r.lastIndex=b
s=r.exec(a)
if(s==null)return null
return new A.cd(s)}}
A.cd.prototype={
gbN(){var s=this.b
return s.index+s[0].length},
$ieT:1}
A.cV.prototype={
gn(){var s=this.d
return s==null?t.d.a(s):s},
m(){var s,r,q,p,o,n,m=this,l=m.b
if(l==null)return!1
s=m.c
r=l.length
if(s<=r){q=m.a
p=q.bl(l,s)
if(p!=null){m.d=p
o=p.gbN()
if(p.b.index===o){s=!1
if(q.b.unicode){q=m.c
n=q+1
if(n<r){r=l.charCodeAt(q)
if(r>=55296&&r<=56319){s=l.charCodeAt(n)
s=s>=56320&&s<=57343}}}o=(s?o+1:o)+1}m.c=o
return!0}}m.b=m.d=null
return!1}}
A.ar.prototype={
gt(a){return B.a4},
$ih:1}
A.b_.prototype={
bq(a,b,c,d){var s=A.D(b,0,c,d,null)
throw A.a(s)},
ap(a,b,c,d){if(b>>>0!==b||b>c)this.bq(a,b,c,d)}}
A.bL.prototype={
gt(a){return B.a5},
$ih:1}
A.as.prototype={
gl(a){return a.length},
$iC:1}
A.aY.prototype={
k(a,b){A.T(b,a,a.length)
return a[b]},
q(a,b,c){a.$flags&2&&A.K(a)
A.T(b,a,a.length)
a[b]=c},
$ic:1,
$if:1}
A.aZ.prototype={
q(a,b,c){a.$flags&2&&A.K(a)
A.T(b,a,a.length)
a[b]=c},
b7(a,b,c,d,e){var s,r,q
a.$flags&2&&A.K(a,5)
s=a.length
this.ap(a,b,s,"start")
this.ap(a,c,s,"end")
if(b>c)A.an(A.D(b,0,c,null,null))
r=c-b
if(e<0)A.an(A.M(e,null))
if(16-e<r)A.an(A.e9("Not enough elements"))
q=e!==0||16!==r?d.subarray(e,e+r):d
a.set(q,b)
return},
$ic:1,
$if:1}
A.bM.prototype={
gt(a){return B.a6},
$ih:1}
A.bN.prototype={
gt(a){return B.a7},
$ih:1}
A.bO.prototype={
gt(a){return B.a8},
k(a,b){A.T(b,a,a.length)
return a[b]},
$ih:1}
A.bP.prototype={
gt(a){return B.a9},
k(a,b){A.T(b,a,a.length)
return a[b]},
$ih:1}
A.bQ.prototype={
gt(a){return B.aa},
k(a,b){A.T(b,a,a.length)
return a[b]},
$ih:1}
A.bR.prototype={
gt(a){return B.ac},
k(a,b){A.T(b,a,a.length)
return a[b]},
$ih:1}
A.bS.prototype={
gt(a){return B.ad},
k(a,b){A.T(b,a,a.length)
return a[b]},
$ih:1}
A.b0.prototype={
gt(a){return B.ae},
gl(a){return a.length},
k(a,b){A.T(b,a,a.length)
return a[b]},
$ih:1}
A.b1.prototype={
gt(a){return B.af},
gl(a){return a.length},
k(a,b){A.T(b,a,a.length)
return a[b]},
$ih:1}
A.bc.prototype={}
A.bd.prototype={}
A.be.prototype={}
A.bf.prototype={}
A.J.prototype={
j(a){return A.bm(v.typeUniverse,this,a)},
C(a){return A.fb(v.typeUniverse,this,a)}}
A.c9.prototype={}
A.dl.prototype={
h(a){return A.E(this.a,null)}}
A.c8.prototype={
h(a){return this.a}}
A.bi.prototype={$iR:1}
A.cX.prototype={
$1(a){var s=this.a,r=s.a
s.a=null
r.$0()},
$S:5}
A.cW.prototype={
$1(a){var s,r
this.a.a=a
s=this.b
r=this.c
s.firstChild?s.removeChild(r):s.appendChild(r)},
$S:12}
A.cY.prototype={
$0(){this.a.$0()},
$S:2}
A.cZ.prototype={
$0(){this.a.$0()},
$S:2}
A.dj.prototype={
bd(a,b){if(self.setTimeout!=null)self.setTimeout(A.aE(new A.dk(this,b),0),a)
else throw A.a(A.c0("`setTimeout()` not found."))}}
A.dk.prototype={
$0(){this.b.$0()},
$S:0}
A.c4.prototype={}
A.dw.prototype={
$1(a){return this.a.$2(0,a)},
$S:3}
A.dx.prototype={
$2(a,b){this.a.$2(1,new A.aN(a,b))},
$S:13}
A.dG.prototype={
$2(a,b){this.a(a,b)},
$S:14}
A.N.prototype={
h(a){return A.k(this.a)},
$il:1,
gP(){return this.b}}
A.c6.prototype={
aJ(a){var s=this.a
if((s.a&30)!==0)throw A.a(A.e9("Future already completed"))
s.a1(A.j0(a,null))}}
A.b9.prototype={}
A.ax.prototype={
bV(a){var s
if((this.c&15)!==6)return!0
s=this.b.b
return s.a8(s,this.d,a.a)},
bR(a){var s,r=this.e,q=null,p=a.a,o=this.b.b
if(t.C.b(r))q=o.bA(o,r,p,a.b)
else q=o.a8(o,r,p)
try{p=q
return p}catch(s){if(t._.b(A.aG(s))){if((this.c&1)!==0)throw A.a(A.M("The error handler of Future.then must return a value of the returned future's type","onError"))
throw A.a(A.M("The error handler of Future.catchError must return a value of the future's type","onError"))}else throw s}}}
A.w.prototype={
al(a,b,c){var s,r,q=$.v
if(q===B.e){if(b!=null&&!t.C.b(b)&&!t.v.b(b))throw A.a(A.eC(b,"onError",u.c))}else{a=q.aB(q,a)
if(b!=null)b=A.ji(b,q)}s=new A.w(q,c.j("w<0>"))
r=b==null?1:3
this.a0(new A.ax(s,r,a,b,this.$ti.j("@<1>").C(c).j("ax<1,2>")))
return s},
aZ(a,b){return this.al(a,null,b)},
aF(a,b,c){var s=new A.w($.v,c.j("w<0>"))
this.a0(new A.ax(s,19,a,b,this.$ti.j("@<1>").C(c).j("ax<1,2>")))
return s},
bD(a){this.a=this.a&1|16
this.c=a},
R(a){this.a=a.a&30|this.a&1
this.c=a.c},
a0(a){var s=this,r=s.a
if(r<=3){a.a=s.c
s.c=a}else{if((r&4)!==0){r=s.c
if((r.a&24)===0){r.a0(a)
return}s.R(r)}r=s.b
r.K(r,new A.d1(s,a))}},
az(a){var s,r,q,p,o,n=this,m={}
m.a=a
if(a==null)return
s=n.a
if(s<=3){r=n.c
n.c=a
if(r!=null){q=a.a
for(p=a;q!=null;p=q,q=o)o=q.a
p.a=r}}else{if((s&4)!==0){s=n.c
if((s.a&24)===0){s.az(a)
return}n.R(s)}m.a=n.T(a)
s=n.b
s.K(s,new A.d5(m,n))}},
S(){var s=this.c
this.c=null
return this.T(s)},
T(a){var s,r,q
for(s=a,r=null;s!=null;r=s,s=q){q=s.a
s.a=r}return r},
aq(a){var s=this,r=s.S()
s.a=8
s.c=a
A.ay(s,r)},
bg(a){var s=this.S()
this.R(a)
A.ay(this,s)},
a2(a){var s=this.S()
this.bD(a)
A.ay(this,s)},
be(a){if(this.$ti.j("Y<1>").b(a)){this.ao(a)
return}this.bf(a)},
bf(a){var s
this.a^=2
s=this.b
s.K(s,new A.d3(this,a))},
ao(a){A.eb(a,this,!1)
return},
a1(a){var s
this.a^=2
s=this.b
s.K(s,new A.d2(this,a))},
$iY:1}
A.d1.prototype={
$0(){A.ay(this.a,this.b)},
$S:0}
A.d5.prototype={
$0(){A.ay(this.b,this.a.a)},
$S:0}
A.d4.prototype={
$0(){A.eb(this.a.a,this.b,!0)},
$S:0}
A.d3.prototype={
$0(){this.a.aq(this.b)},
$S:0}
A.d2.prototype={
$0(){this.a.a2(this.b)},
$S:0}
A.d8.prototype={
$0(){var s,r,q,p,o,n,m,l=this,k=null
try{q=l.a.a
p=q.b.b
k=p.aC(p,q.d)}catch(o){s=A.aG(o)
r=A.bu(o)
if(l.c&&l.b.a.c.a===s){q=l.a
q.c=l.b.a.c}else{q=l.a
q.c=new A.N(s,r)}q.b=!0
return}if(k instanceof A.w&&(k.a&24)!==0){if((k.a&16)!==0){q=l.a
q.c=k.c
q.b=!0}return}if(k instanceof A.w){n=l.b.a
m=new A.w(n.b,n.$ti)
k.al(new A.d9(m,n),new A.da(m),t.n)
q=l.a
q.c=m
q.b=!1}},
$S:0}
A.d9.prototype={
$1(a){this.a.bg(this.b)},
$S:5}
A.da.prototype={
$2(a,b){this.a.a2(new A.N(a,b))},
$S:15}
A.d7.prototype={
$0(){var s,r,q,p,o,n
try{q=this.a
p=q.a
o=p.b.b
q.c=o.a8(o,p.d,this.b)}catch(n){s=A.aG(n)
r=A.bu(n)
q=this.a
q.c=new A.N(s,r)
q.b=!0}},
$S:0}
A.d6.prototype={
$0(){var s,r,q,p,o,n,m=this
try{s=m.a.a.c
p=m.b
if(p.a.bV(s)&&p.a.e!=null){p.c=p.a.bR(s)
p.b=!1}}catch(o){r=A.aG(o)
q=A.bu(o)
p=m.a.a.c
if(p.a===r){n=m.b
n.c=p
p=n}else{p=m.b
p.c=new A.N(r,q)}p.b=!0}},
$S:0}
A.c5.prototype={}
A.ch.prototype={}
A.cT.prototype={
bJ(a,b){return new A.cU(this,this.bw(this,a),b)},
bp(a,b,c){var s=null
A.jj(b,c)
return},
bC(a,b){var s,r,q=$.v
if(q===a)return b.$0()
s=q
$.v=a
try{q=b.$0()
return q}finally{$.v=s}r=null.gb2()
return null.c_(r,r.gaw(),a,b)},
aC(a,b){return this.bC(a,b,t.z)},
bB(a,b,c){var s,r,q=$.v
if(q===a)return b.$1(c)
s=q
$.v=a
try{q=b.$1(c)
return q}finally{$.v=s}r=null.gb2()
return null.c0(r,r.gaw(),a,b,c)},
a8(a,b,c){var s=t.z
return this.bB(a,b,c,s,s)},
bz(a,b,c,d){var s,r,q=$.v
if(q===a)return b.$2(c,d)
s=q
$.v=a
try{q=b.$2(c,d)
return q}finally{$.v=s}r=null.gb2()
return null.c1(r,r.gaw(),a,b,c,d)},
bA(a,b,c,d){var s=t.z
return this.bz(a,b,c,d,s,s,s)},
bv(a,b){return b},
bw(a,b){return this.bv(a,b,t.z)},
bx(a,b){return b},
aB(a,b){var s=t.z
return this.bx(a,b,s,s)},
bu(a,b){return b},
aA(a,b){var s=t.z
return this.bu(a,b,s,s,s)},
bk(a,b,c){return null},
K(a,b){A.jk(a,b)
return}}
A.cU.prototype={
$0(){var s=this.a
return s.aC(s,this.b)},
$S(){return this.c.j("0()")}}
A.dE.prototype={
$0(){A.hq(this.a,this.b)},
$S:0}
A.e.prototype={
gA(a){return new A.aq(a,this.gl(a),A.al(a).j("aq<e.E>"))},
D(a,b){return this.k(a,b)},
V(a,b){return new A.P(a,A.al(a).j("@<e.E>").C(b).j("P<1,2>"))},
bO(a,b,c,d){var s,r=d==null?A.al(a).j("e.E").a(d):d
A.b4(b,c,this.gl(a))
for(s=b;s<c;++s)this.q(a,s,r)},
h(a){return A.e2(a,"[","]")},
$ic:1,
$if:1}
A.Q.prototype={
F(a,b){var s,r,q,p
for(s=this.gO(),s=s.gA(s),r=A.V(this).j("Q.V");s.m();){q=s.gn()
p=this.k(0,q)
b.$2(q,p==null?r.a(p):p)}},
gl(a){var s=this.gO()
return s.gl(s)},
h(a){return A.e6(this)},
$iz:1}
A.cE.prototype={
$2(a,b){var s,r=this.a
if(!r.a)this.b.a+=", "
r.a=!1
r=this.b
s=A.k(a)
r.a=(r.a+=s)+": "
s=A.k(b)
r.a+=s},
$S:16}
A.cj.prototype={
q(a,b,c){throw A.a(A.c0("Cannot modify unmodifiable map"))}}
A.aX.prototype={
k(a,b){return this.a.k(0,b)},
q(a,b,c){this.a.q(0,b,c)},
gl(a){var s=this.a
return s.gl(s)},
h(a){return this.a.h(0)},
$iz:1}
A.aw.prototype={}
A.at.prototype={
h(a){return A.e2(this,"{","}")},
D(a,b){var s,r
A.e7(b,"index")
s=this.gA(this)
for(r=b;s.m();){if(r===0)return s.gn();--r}throw A.a(A.e1(b,b-r,this,"index"))},
$ic:1}
A.bn.prototype={}
A.ca.prototype={
k(a,b){var s,r=this.b
if(r==null)return this.c.k(0,b)
else if(typeof b!="string")return null
else{s=r[b]
return typeof s=="undefined"?this.bt(b):s}},
gl(a){return this.b==null?this.c.a:this.J().length},
gO(){if(this.b==null){var s=this.c
return new A.ad(s,A.V(s).j("ad<1>"))}return new A.cb(this)},
q(a,b,c){var s,r,q=this
if(q.b==null)q.c.q(0,b,c)
else if(q.N(b)){s=q.b
s[b]=c
r=q.a
if(r==null?s!=null:r!==s)r[b]=null}else q.bH().q(0,b,c)},
N(a){if(this.b==null)return this.c.N(a)
return Object.prototype.hasOwnProperty.call(this.a,a)},
F(a,b){var s,r,q,p,o=this
if(o.b==null)return o.c.F(0,b)
s=o.J()
for(r=0;r<s.length;++r){q=s[r]
p=o.b[q]
if(typeof p=="undefined"){p=A.dy(o.a[q])
o.b[q]=p}b.$2(q,p)
if(s!==o.c)throw A.a(A.ap(o))}},
J(){var s=this.c
if(s==null)s=this.c=A.j(Object.keys(this.a),t.s)
return s},
bH(){var s,r,q,p,o,n=this
if(n.b==null)return n.c
s=A.e5(t.N,t.z)
r=n.J()
for(q=0;p=r.length,q<p;++q){o=r[q]
s.q(0,o,n.k(0,o))}if(p===0)r.push("")
else B.c.W(r)
n.a=n.b=null
return n.c=s},
bt(a){var s
if(!Object.prototype.hasOwnProperty.call(this.a,a))return null
s=A.dy(this.a[a])
return this.b[a]=s}}
A.cb.prototype={
gl(a){return this.a.gl(0)},
D(a,b){var s=this.a
return s.b==null?s.gO().D(0,b):s.J()[b]},
gA(a){var s=this.a
if(s.b==null){s=s.gO()
s=s.gA(s)}else{s=s.J()
s=new J.X(s,s.length,A.a6(s).j("X<1>"))}return s}}
A.dt.prototype={
$0(){var s,r
try{s=new TextDecoder("utf-8",{fatal:true})
return s}catch(r){}return null},
$S:6}
A.ds.prototype={
$0(){var s,r
try{s=new TextDecoder("utf-8",{fatal:false})
return s}catch(r){}return null},
$S:6}
A.co.prototype={
bW(a0,a1,a2){var s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,c,b,a="Invalid base64 encoding length "
a2=A.b4(a1,a2,a0.length)
s=$.h3()
for(r=a1,q=r,p=null,o=-1,n=-1,m=0;r<a2;r=l){l=r+1
k=a0.charCodeAt(r)
if(k===37){j=l+2
if(j<=a2){i=A.dK(a0.charCodeAt(l))
h=A.dK(a0.charCodeAt(l+1))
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
if(k===61)continue}k=g}if(f!==-2){if(p==null){p=new A.A("")
e=p}else e=p
e.a+=B.a.i(a0,q,r)
d=A.a1(k)
e.a+=d
q=l
continue}}throw A.a(A.y("Invalid base64 data",a0,r))}if(p!=null){e=B.a.i(a0,q,a2)
e=p.a+=e
d=e.length
if(o>=0)A.eD(a0,n,a2,o,m,d)
else{c=B.b.Z(d-1,4)+1
if(c===1)throw A.a(A.y(a,a0,a2))
while(c<4){e+="="
p.a=e;++c}}e=p.a
return B.a.H(a0,a1,a2,e.charCodeAt(0)==0?e:e)}b=a2-a1
if(o>=0)A.eD(a0,n,a2,o,m,b)
else{c=B.b.Z(b,4)
if(c===1)throw A.a(A.y(a,a0,a2))
if(c>1)a0=B.a.H(a0,a2,a2,c===2?"==":"=")}return a0}}
A.cp.prototype={}
A.bA.prototype={}
A.bC.prototype={}
A.ct.prototype={}
A.cB.prototype={
bK(a,b){var s=A.jg(a,this.gbM().a)
return s},
gbM(){return B.C}}
A.cC.prototype={}
A.cQ.prototype={}
A.cS.prototype={
ab(a){var s,r,q,p=A.b4(0,null,a.length)
if(p===0)return new Uint8Array(0)
s=p*3
r=new Uint8Array(s)
q=new A.du(r)
if(q.bn(a,0,p)!==p)q.aa()
return new Uint8Array(r.subarray(0,A.iO(0,q.b,s)))}}
A.du.prototype={
aa(){var s=this,r=s.c,q=s.b,p=s.b=q+1
r.$flags&2&&A.K(r)
r[q]=239
q=s.b=p+1
r[p]=191
s.b=q+1
r[q]=189},
bI(a,b){var s,r,q,p,o=this
if((b&64512)===56320){s=65536+((a&1023)<<10)|b&1023
r=o.c
q=o.b
p=o.b=q+1
r.$flags&2&&A.K(r)
r[q]=s>>>18|240
q=o.b=p+1
r[p]=s>>>12&63|128
p=o.b=q+1
r[q]=s>>>6&63|128
o.b=p+1
r[p]=s&63|128
return!0}else{o.aa()
return!1}},
bn(a,b,c){var s,r,q,p,o,n,m,l,k=this
if(b!==c&&(a.charCodeAt(c-1)&64512)===55296)--c
for(s=k.c,r=s.$flags|0,q=s.length,p=b;p<c;++p){o=a.charCodeAt(p)
if(o<=127){n=k.b
if(n>=q)break
k.b=n+1
r&2&&A.K(s)
s[n]=o}else{n=o&64512
if(n===55296){if(k.b+4>q)break
m=p+1
if(k.bI(o,a.charCodeAt(m)))p=m}else if(n===56320){if(k.b+3>q)break
k.aa()}else if(o<=2047){n=k.b
l=n+1
if(l>=q)break
k.b=l
r&2&&A.K(s)
s[n]=o>>>6|192
k.b=l+1
s[l]=o&63|128}else{n=k.b
if(n+2>=q)break
l=k.b=n+1
r&2&&A.K(s)
s[n]=o>>>12|224
n=k.b=l+1
s[l]=o>>>6&63|128
k.b=n+1
s[n]=o&63|128}}}return p}}
A.cR.prototype={
ab(a){return new A.dr(this.a).bj(a,0,null,!0)}}
A.dr.prototype={
bj(a,b,c,d){var s,r,q,p,o,n,m=this,l=A.b4(b,c,J.cn(a))
if(b===l)return""
if(a instanceof Uint8Array){s=a
r=s
q=0}else{r=A.iB(a,b,l)
l-=b
q=b
b=0}if(l-b>=15){p=m.a
o=A.iA(p,r,b,l)
if(o!=null){if(!p)return o
if(o.indexOf("\ufffd")<0)return o}}o=m.a3(r,b,l,!0)
p=m.b
if((p&1)!==0){n=A.iC(p)
m.b=0
throw A.a(A.y(n,a,q+m.c))}return o},
a3(a,b,c,d){var s,r,q=this
if(c-b>1000){s=B.b.bF(b+c,2)
r=q.a3(a,b,s,!1)
if((q.b&1)!==0)return r
return r+q.a3(a,s,c,d)}return q.bL(a,b,c,d)},
bL(a,b,c,d){var s,r,q,p,o,n,m,l=this,k=65533,j=l.b,i=l.c,h=new A.A(""),g=b+1,f=a[b]
A:for(s=l.a;;){for(;;g=p){r="AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAFFFFFFFFFFFFFFFFGGGGGGGGGGGGGGGGHHHHHHHHHHHHHHHHHHHHHHHHHHHIHHHJEEBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBKCCCCCCCCCCCCDCLONNNMEEEEEEEEEEE".charCodeAt(f)&31
i=j<=32?f&61694>>>r:(f&63|i<<6)>>>0
j=" \x000:XECCCCCN:lDb \x000:XECCCCCNvlDb \x000:XECCCCCN:lDb AAAAA\x00\x00\x00\x00\x00AAAAA00000AAAAA:::::AAAAAGG000AAAAA00KKKAAAAAG::::AAAAA:IIIIAAAAA000\x800AAAAA\x00\x00\x00\x00 AAAAA".charCodeAt(j+r)
if(j===0){q=A.a1(i)
h.a+=q
if(g===c)break A
break}else if((j&1)!==0){if(s)switch(j){case 69:case 67:q=A.a1(k)
h.a+=q
break
case 65:q=A.a1(k)
h.a+=q;--g
break
default:q=A.a1(k)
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
break}p=n}if(o-g<20)for(m=g;m<o;++m){q=A.a1(a[m])
h.a+=q}else{q=A.eX(a,g,o)
h.a+=q}if(o===c)break A
g=p}else g=p}if(d&&j>32)if(s){s=A.a1(k)
h.a+=s}else{l.b=77
l.c=c
return""}l.b=j
l.c=i
s=h.a
return s.charCodeAt(0)==0?s:s}}
A.dq.prototype={
$2(a,b){var s,r
if(typeof b=="string")this.a.set(a,b)
else if(b==null)this.a.set(a,"")
else for(s=J.aH(b),r=this.a;s.m();){b=s.gn()
if(typeof b=="string")r.append(a,b)
else if(b==null)r.append(a,"")
else A.fo(b)}},
$S:7}
A.d_.prototype={
h(a){return this.ar()}}
A.l.prototype={
gP(){return A.hJ(this)}}
A.bw.prototype={
h(a){var s=this.a
if(s!=null)return"Assertion failed: "+A.cu(s)
return"Assertion failed"}}
A.R.prototype={}
A.H.prototype={
ga5(){return"Invalid argument"+(!this.a?"(s)":"")},
ga4(){return""},
h(a){var s=this,r=s.c,q=r==null?"":" ("+r+")",p=s.d,o=p==null?"":": "+A.k(p),n=s.ga5()+q+o
if(!s.a)return n
return n+s.ga4()+": "+A.cu(s.gag())},
gag(){return this.b}}
A.b3.prototype={
gag(){return this.b},
ga5(){return"RangeError"},
ga4(){var s,r=this.e,q=this.f
if(r==null)s=q!=null?": Not less than or equal to "+A.k(q):""
else if(q==null)s=": Not greater than or equal to "+A.k(r)
else if(q>r)s=": Not in inclusive range "+A.k(r)+".."+A.k(q)
else s=q<r?": Valid value range is empty":": Only valid value is "+A.k(r)
return s}}
A.bD.prototype={
gag(){return this.b},
ga5(){return"RangeError"},
ga4(){if(this.b<0)return": index must not be negative"
var s=this.f
if(s===0)return": no indices are valid"
return": index should be less than "+s},
gl(a){return this.f}}
A.b8.prototype={
h(a){return"Unsupported operation: "+this.a}}
A.bY.prototype={
h(a){return"UnimplementedError: "+this.a}}
A.b7.prototype={
h(a){return"Bad state: "+this.a}}
A.bB.prototype={
h(a){var s=this.a
if(s==null)return"Concurrent modification during iteration."
return"Concurrent modification during iteration: "+A.cu(s)+"."}}
A.bT.prototype={
h(a){return"Out of Memory"},
gP(){return null},
$il:1}
A.b6.prototype={
h(a){return"Stack Overflow"},
gP(){return null},
$il:1}
A.d0.prototype={
h(a){return"Exception: "+this.a}}
A.O.prototype={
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
k=""}return g+l+B.a.i(e,i,j)+k+"\n"+B.a.b5(" ",f-i+l.length)+"^\n"}else return f!=null?g+(" (at offset "+A.k(f)+")"):g}}
A.q.prototype={
V(a,b){return A.hi(this,A.V(this).j("q.E"),b)},
gl(a){var s,r=this.gA(this)
for(s=0;r.m();)++s
return s},
D(a,b){var s,r
A.e7(b,"index")
s=this.gA(this)
for(r=b;s.m();){if(r===0)return s.gn();--r}throw A.a(A.e1(b,b-r,this,"index"))},
h(a){return A.hz(this,"(",")")}}
A.r.prototype={
gp(a){return A.i.prototype.gp.call(this,0)},
h(a){return"null"}}
A.i.prototype={$ii:1,
E(a,b){return this===b},
gp(a){return A.bV(this)},
h(a){return"Instance of '"+A.bW(this)+"'"},
gt(a){return A.jD(this)},
toString(){return this.h(this)}}
A.ci.prototype={
h(a){return""},
$ia2:1}
A.A.prototype={
gl(a){return this.a.length},
h(a){var s=this.a
return s.charCodeAt(0)==0?s:s}}
A.cP.prototype={
$2(a,b){var s,r,q,p=B.a.aR(b,"=")
if(p===-1){if(b!=="")a.q(0,A.ej(b,0,b.length,this.a,!0),"")}else if(p!==0){s=B.a.i(b,0,p)
r=B.a.I(b,p+1)
q=this.a
a.q(0,A.ej(s,0,s.length,q,!0),A.ej(r,0,r.length,q,!0))}return a},
$S:17}
A.cO.prototype={
$2(a,b){throw A.a(A.y("Illegal IPv6 address, "+a,this.a,b))},
$S:18}
A.bo.prototype={
gU(){var s,r,q,p,o=this,n=o.w
if(n===$){s=o.a
r=s.length!==0?s+":":""
q=o.c
p=q==null
if(!p||s==="file"){s=r+"//"
r=o.b
if(r.length!==0)s=s+r+"@"
if(!p)s+=q
r=o.d
if(r!=null)s=s+":"+A.k(r)}else s=r
s+=o.e
r=o.f
if(r!=null)s=s+"?"+r
r=o.r
if(r!=null)s=s+"#"+r
n=o.w=s.charCodeAt(0)==0?s:s}return n},
gp(a){var s,r=this,q=r.y
if(q===$){s=B.a.gp(r.gU())
r.y!==$&&A.cm()
r.y=s
q=s}return q},
gaj(){var s,r=this,q=r.z
if(q===$){s=r.f
s=A.f1(s==null?"":s)
r.z!==$&&A.cm()
q=r.z=new A.aw(s,t.h)}return q},
gb1(){return this.b},
gae(){var s=this.c
if(s==null)return""
if(B.a.v(s,"[")&&!B.a.u(s,"v",1))return B.a.i(s,1,s.length-1)
return s},
gY(){var s=this.d
return s==null?A.fc(this.a):s},
gai(){var s=this.f
return s==null?"":s},
gaL(){var s=this.r
return s==null?"":s},
ak(a){var s,r,q,p,o=this,n=o.a,m=n==="file",l=o.b,k=o.d,j=o.c
if(!(j!=null))j=l.length!==0||k!=null||m?"":null
s=o.e
if(!m)r=j!=null&&s.length!==0
else r=!0
if(r&&!B.a.v(s,"/"))s="/"+s
q=s
p=A.eh(null,0,0,a)
return A.ef(n,l,j,k,q,p,o.r)},
gaU(){if(this.a!==""){var s=this.r
s=(s==null?"":s)===""}else s=!1
return s},
gaN(){return this.c!=null},
gaQ(){return this.f!=null},
gaO(){return this.r!=null},
h(a){return this.gU()},
E(a,b){var s,r,q,p=this
if(b==null)return!1
if(p===b)return!0
s=!1
if(t.R.b(b))if(p.a===b.ga_())if(p.c!=null===b.gaN())if(p.b===b.gb1())if(p.gae()===b.gae())if(p.gY()===b.gY())if(p.e===b.gaY()){r=p.f
q=r==null
if(!q===b.gaQ()){if(q)r=""
if(r===b.gai()){r=p.r
q=r==null
if(!q===b.gaO()){s=q?"":r
s=s===b.gaL()}}}}return s},
$ic1:1,
ga_(){return this.a},
gaY(){return this.e}}
A.dp.prototype={
$2(a,b){var s=this.b,r=this.a
s.a+=r.a
r.a="&"
r=A.fi(1,a,B.d,!0)
r=s.a+=r
if(b!=null&&b.length!==0){s.a=r+"="
r=A.fi(1,b,B.d,!0)
s.a+=r}},
$S:19}
A.dn.prototype={
$2(a,b){var s,r
if(b==null||typeof b=="string")this.a.$2(a,b)
else for(s=J.aH(b),r=this.a;s.m();)r.$2(a,s.gn())},
$S:7}
A.cN.prototype={
gb0(){var s,r,q,p,o=this,n=null,m=o.c
if(m==null){m=o.a
s=o.b[0]+1
r=B.a.X(m,"?",s)
q=m.length
if(r>=0){p=A.bp(m,r+1,q,256,!1,!1)
q=r}else p=n
m=o.c=new A.c7("data","",n,n,A.bp(m,s,q,128,!1,!1),p,n)}return m},
h(a){var s=this.a
return this.b[0]===-1?"data:"+s:s}}
A.cg.prototype={
gaN(){return this.c>0},
gaP(){return this.c>0&&this.d+1<this.e},
gaQ(){return this.f<this.r},
gaO(){return this.r<this.a.length},
gaU(){return this.b>0&&this.r>=this.a.length},
ga_(){var s=this.w
return s==null?this.w=this.bi():s},
bi(){var s,r=this,q=r.b
if(q<=0)return""
s=q===4
if(s&&B.a.v(r.a,"http"))return"http"
if(q===5&&B.a.v(r.a,"https"))return"https"
if(s&&B.a.v(r.a,"file"))return"file"
if(q===7&&B.a.v(r.a,"package"))return"package"
return B.a.i(r.a,0,q)},
gb1(){var s=this.c,r=this.b+3
return s>r?B.a.i(this.a,r,s-1):""},
gae(){var s=this.c
return s>0?B.a.i(this.a,s,this.d):""},
gY(){var s,r=this
if(r.gaP())return A.jM(B.a.i(r.a,r.d+1,r.e))
s=r.b
if(s===4&&B.a.v(r.a,"http"))return 80
if(s===5&&B.a.v(r.a,"https"))return 443
return 0},
gaY(){return B.a.i(this.a,this.e,this.f)},
gai(){var s=this.f,r=this.r
return s<r?B.a.i(this.a,s+1,r):""},
gaL(){var s=this.r,r=this.a
return s<r.length?B.a.I(r,s+1):""},
gaj(){if(this.f>=this.r)return B.a0
return new A.aw(A.f1(this.gai()),t.h)},
ak(a){var s,r,q,p,o,n=this,m=null,l=n.ga_(),k=l==="file",j=n.c,i=j>0?B.a.i(n.a,n.b+3,j):"",h=n.gaP()?n.gY():m
j=n.c
if(j>0)s=B.a.i(n.a,j,n.d)
else s=i.length!==0||h!=null||k?"":m
j=n.a
r=B.a.i(j,n.e,n.f)
if(!k)q=s!=null&&r.length!==0
else q=!0
if(q&&!B.a.v(r,"/"))r="/"+r
p=A.eh(m,0,0,a)
q=n.r
o=q<j.length?B.a.I(j,q+1):m
return A.ef(l,i,s,h,r,p,o)},
gp(a){var s=this.x
return s==null?this.x=B.a.gp(this.a):s},
E(a,b){if(b==null)return!1
if(this===b)return!0
return t.R.b(b)&&this.a===b.h(0)},
h(a){return this.a},
$ic1:1}
A.c7.prototype={}
A.cF.prototype={
h(a){return"Promise was rejected with a value of `"+(this.a?"undefined":"null")+"`."}}
A.dX.prototype={
$1(a){var s=this.a.a
if((s.a&30)!==0)A.an(A.e9("Future already completed"))
s.be(a)
return null},
$S:3}
A.dY.prototype={
$1(a){if(a==null)return this.a.aJ(new A.cF(a===undefined))
return this.a.aJ(a)},
$S:3}
A.n.prototype={
ar(){return"Kind."+this.b},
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
A.B.prototype={
ar(){return"_MatchPosition."+this.b}}
A.cv.prototype={
aK(a){var s,r,q,p,o,n,m,l,k,j,i
if(a.length===0)return A.j([],t.M)
s=a.toLowerCase()
r=A.j([],t.r)
for(q=this.a,p=q.length,o=s.length>1,n="dart:"+s,m=0;m<q.length;q.length===p||(0,A.cl)(q),++m){l=q[m]
k=new A.cy(r,l)
j=l.a.toLowerCase()
i=l.b.toLowerCase()
if(j===s||i===s||j===n)k.$1(B.ah)
else if(o)if(B.a.v(j,s)||B.a.v(i,s))k.$1(B.ai)
else if(B.a.M(j,s)||B.a.M(i,s))k.$1(B.aj)}B.c.b9(r,new A.cw())
q=t.V
q=A.eN(new A.ae(r,new A.cx(),q),q.j("I.E"))
return q}}
A.cy.prototype={
$1(a){this.a.push(new A.cf(this.b,a))},
$S:20}
A.cw.prototype={
$2(a,b){var s,r,q=a.b.a-b.b.a
if(q!==0)return q
s=a.a
r=b.a
q=s.c-r.c
if(q!==0)return q
q=s.gaD()-r.gaD()
if(q!==0)return q
q=s.f-r.f
if(q!==0)return q
return s.a.length-r.a.length},
$S:21}
A.cx.prototype={
$1(a){return a.a},
$S:22}
A.x.prototype={
gaD(){var s=0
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
A.cs.prototype={}
A.cH.prototype={
ba(a,b){var s,r,q,p,o,n,m,l,k,j=b.length
if(j===0)return B.a_
s=this.a
if(s==null)return A.j([new A.ag(!1,b)],t.F)
r=A.j([],t.F)
q=new A.cV(s,b,0)
p=t.d
o=0
while(q.m()){n=q.d
m=(n==null?p.a(n):n).b
l=m.index
if(l>o)r.push(new A.ag(!1,B.a.i(b,o,l)))
k=m[0]
k.toString
r.push(new A.ag(!0,k))
o=l+m[0].length}if(o<j)r.push(new A.ag(!1,B.a.I(b,o)))
return r}}
A.dP.prototype={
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
q=new A.dO(p,r,q)
if(typeof q=="function")A.an(A.M("Attempting to rewrap a JS function.",null))
n=function(b,c){return function(){return b(c)}}(A.iM,q)
n[$.dZ()]=q
p.a=s.setTimeout(n,2000)},
$S:1}
A.dO.prototype={
$0(){this.b.setAttribute("d",u.p)
this.c.classList.remove("copied")
this.a.a=null},
$S:2}
A.dB.prototype={
$0(){var s,r=v.G.document.body
if(r==null)return""
if(J.G(r.getAttribute("data-using-base-href"),"false")){s=r.getAttribute("data-base-href")
return s==null?"":s}else return""},
$S:23}
A.dS.prototype={
$0(){A.jR("Could not activate search functionality.")
var s=this.a
if(s!=null)s.placeholder="Failed to initialize search"
s=this.b
if(s!=null)s.placeholder="Failed to initialize search"
s=this.c
if(s!=null)s.placeholder="Failed to initialize search"},
$S:0}
A.dR.prototype={
$1(a){return this.b4(a)},
b4(a){var s=0,r=A.fB(t.P),q,p=this,o,n,m,l,k,j,i,h,g
var $async$$1=A.fG(function(b,c){if(b===1)return A.fq(c,r)
for(;;)switch(s){case 0:if(!J.G(a.status,200)){p.a.$0()
s=1
break}i=J
h=t.j
g=B.w
s=3
return A.fp(A.dW(a.text(),t.N),$async$$1)
case 3:o=i.hc(h.a(g.bK(c,null)),t.a)
n=o.$ti.j("ae<e.E,x>")
n=A.eN(new A.ae(o,A.jS(),n),n.j("I.E"))
m=new A.cv(n)
n=v.G
l=A.c3(J.ao(n.window.location),0,null).gaj().k(0,"search")
if(l!=null){k=A.hy(m.aK(l))
j=k==null?null:k.e
if(j!=null){n.window.location.assign($.bv()+j)
s=1
break}}n=p.b
if(n!=null)A.ec(m).af(n)
n=p.c
if(n!=null)A.ec(m).af(n)
n=p.d
if(n!=null)A.ec(m).af(n)
case 1:return A.fr(q,r)}})
return A.fs($async$$1,r)},
$S:8}
A.dd.prototype={
gG(){var s,r=this,q=r.c
if(q===$){s=A.Z()
s.setAttribute("role","listbox")
s.setAttribute("aria-expanded","false")
s.style.display="none"
s.classList.add("tt-menu")
s.appendChild(r.gaX())
s.appendChild(r.gam())
r.c!==$&&A.cm()
r.c=s
q=s}return q},
gaX(){var s,r=this.d
if(r===$){s=A.Z()
s.classList.add("enter-search-message")
this.d!==$&&A.cm()
this.d=s
r=s}return r},
gam(){var s,r=this.e
if(r===$){s=A.Z()
s.classList.add("tt-search-results")
this.e!==$&&A.cm()
this.e=s
r=s}return r},
af(a){var s,r,q,p=this
a.disabled=!1
a.setAttribute("placeholder","Search API Docs")
s=v.G
s.document.addEventListener("keydown",A.U(new A.de(a)))
r=A.Z()
r.classList.add("tt-wrapper")
a.replaceWith(r)
a.setAttribute("autocomplete","off")
a.setAttribute("spellcheck","false")
a.classList.add("tt-input")
r.appendChild(a)
r.appendChild(p.gG())
p.b6(a)
if(J.he(s.window.location.href,"search.html")){q=p.b.gaj().k(0,"q")
if(q==null)return
$.es=$.dF
p.bT(q,!0)
p.b8(q)
p.ad()
$.es=10}},
b8(a){var s,r,q,p,o=v.G,n=o.document.getElementById("dartdoc-main-content")
if(n==null)return
n.textContent=""
s=o.document.createElement("section")
s.classList.add("search-summary")
n.appendChild(s)
s=o.document.createElement("h2")
s.textContent="Search Results"
n.appendChild(s)
o=A.Z()
o.classList.add("search-summary")
o.textContent=""+$.dF+' results for "'+a+'"'
n.appendChild(o)
if($.a7.a!==0)for(o=new A.aV($.a7,$.a7.r,$.a7.e);o.m();)n.appendChild(o.d)
else{r=A.Z()
r.classList.add("search-summary")
r.textContent='There was not a match for "'+a+'". Want to try searching from additional Dart-related sites? '
q=A.c3("https://dart.dev/search?cx=011220921317074318178%3A_yy-tmb5t_i&ie=UTF-8&hl=en&q=",0,null).ak(A.eM(["q",a],t.N,t.z))
p=A.e0()
p.setAttribute("href",q.gU())
p.textContent="Search on dart.dev."
r.appendChild(p)
n.appendChild(r)}},
ad(){var s=this.gG()
s.style.display="none"
s.setAttribute("aria-expanded","false")
return s},
b_(a,b,c){var s,r,q,p,o,n=this
n.x=A.j([],t.M)
s=n.w
B.c.W(s)
$.a7.W(0)
r=n.gam()
r.textContent=""
if(b.length===0){n.ad()
return}q=new A.cH(a.length===0?null:A.eU(A.fQ(a),!1))
for(p=b.length,o=0;o<b.length;b.length===p||(0,A.cl)(b),++o)s.push(A.iP(q,b[o]))
for(p=J.aH(c?new A.aW($.a7,A.V($.a7).j("aW<2>")):s);p.m();)r.appendChild(p.gn())
n.x=b
n.y=-1
if(r.hasChildNodes()){r=n.gG()
r.style.display="block"
r.setAttribute("aria-expanded","true")}r=$.dF
r=r>10?'Press "Enter" key to see all '+r+" results":""
n.gaX().textContent=r},
bY(a,b){return this.b_(a,b,!1)},
ac(a,b,c){var s,r,q,p=this
if(p.r===a&&!b)return
if(a.length===0){p.bY("",A.j([],t.M))
return}s=p.a.aK(a)
r=s.length
$.dF=r
q=$.es
if(r>q)s=B.c.bb(s,0,q)
p.r=a
p.b_(a,s,c)},
bT(a,b){return this.ac(a,!1,b)},
aM(a){return this.ac(a,!1,!1)},
bS(a,b){return this.ac(a,b,!1)},
aH(a){var s,r=this
r.y=-1
s=r.f
if(s!=null){a.value=s
r.f=null}r.ad()},
b6(a){var s=this
a.addEventListener("focus",A.U(new A.df(s,a)))
a.addEventListener("blur",A.U(new A.dg(s,a)))
a.addEventListener("input",A.U(new A.dh(s,a)))
a.addEventListener("keydown",A.U(new A.di(s,a)))}}
A.de.prototype={
$1(a){var s
if(!J.G(a.key,"/"))return
s=v.G.document.activeElement
if(s==null||!B.a3.M(0,s.nodeName.toLowerCase())){a.preventDefault()
this.a.focus()}},
$S:1}
A.df.prototype={
$1(a){this.a.bS(this.b.value,!0)},
$S:1}
A.dg.prototype={
$1(a){this.a.aH(this.b)},
$S:1}
A.dh.prototype={
$1(a){this.a.aM(this.b.value)},
$S:1}
A.di.prototype={
$1(a){var s,r,q,p,o,n,m,l,k,j,i,h,g,f=this
if(!J.G(a.type,"keydown"))return
if(J.G(a.code,"Enter")){a.preventDefault()
s=f.a
r=s.y
if(r!==-1){q=s.w[r].getAttribute("data-href")
if(q!=null)v.G.window.location.assign($.bv()+q)
return}else{p=A.c3($.bv()+"search.html",0,null).ak(A.eM(["q",s.r],t.N,t.z))
v.G.window.location.assign(p.gU())
return}}s=f.a
r=s.w
o=r.length-1
n=s.y
if(J.G(a.code,"ArrowUp")){m=s.y
if(m===-1)s.y=o
else s.y=m-1}else if(J.G(a.code,"ArrowDown")){m=s.y
if(m===o)s.y=-1
else s.y=m+1}else if(J.G(a.code,"Escape"))s.aH(f.b)
else{if(s.f!=null){s.f=null
s.aM(f.b.value)}return}m=n!==-1
if(m)r[n].classList.remove("tt-cursor")
l=s.y
if(l!==-1){k=r[l]
k.classList.add("tt-cursor")
r=s.y
if(r===0)s.gG().scrollTop=0
else if(r===o){r=s.gG()
r.scrollTop=r.scrollHeight}else{j=k.offsetTop
i=s.gG().offsetHeight
if(j<i||i<j+k.offsetHeight)k.scrollIntoView()}if(s.f==null)s.f=f.b.value
f.b.value=s.x[s.y].a}else{h=s.f
if(h!=null){r=m
g=h}else{g=null
r=!1}if(r){f.b.value=g
s.f=null}}a.preventDefault()},
$S:1}
A.dz.prototype={
$1(a){a.preventDefault()},
$S:1}
A.dA.prototype={
$1(a){var s=this.a.e
if(s!=null){v.G.window.location.assign($.bv()+s)
a.preventDefault()}},
$S:1}
A.dC.prototype={
$1(a){var s=this.a
if(s!=null)s.classList.toggle("active")
s=this.b
if(s!=null)s.classList.toggle("active")},
$S:1}
A.dD.prototype={
$1(a){return this.b3(a)},
b3(a){var s=0,r=A.fB(t.P),q,p=this,o,n,m
var $async$$1=A.fG(function(b,c){if(b===1)return A.fq(c,r)
for(;;)switch(s){case 0:if(!J.G(a.status,200)){o=A.e0()
o.href="https://dart.dev/tools/dart-doc#troubleshoot"
o.text="Failed to load sidebar. Visit dart.dev for help troubleshooting."
p.a.appendChild(o)
s=1
break}s=3
return A.fp(A.dW(a.text(),t.N),$async$$1)
case 3:n=c
m=A.Z()
m.innerHTML=n
A.fF(p.b,m)
p.a.appendChild(m)
case 1:return A.fr(q,r)}})
return A.fs($async$$1,r)},
$S:8}
A.dT.prototype={
$1(a){var s=this.a,r=v.G
if(a){s.classList.remove("light-theme")
s.classList.add("dark-theme")
r.window.localStorage.setItem("colorTheme","true")}else{s.classList.remove("dark-theme")
s.classList.add("light-theme")
r.window.localStorage.setItem("colorTheme","false")}},
$S:24}
A.dQ.prototype={
$1(a){this.b.$1(!this.a.classList.contains("dark-theme"))},
$S:1};(function aliases(){var s=J.a0.prototype
s.bc=s.h})();(function installTearOffs(){var s=hunkHelpers._static_2,r=hunkHelpers._static_1,q=hunkHelpers._static_0
s(J,"j1","hE",25)
r(A,"ju","hZ",4)
r(A,"jv","i_",4)
r(A,"jw","i0",4)
q(A,"fI","jo",0)
r(A,"jS","ht",26)})();(function inheritance(){var s=hunkHelpers.mixin,r=hunkHelpers.inherit,q=hunkHelpers.inheritMany
r(A.i,null)
q(A.i,[A.e3,J.bE,A.b5,J.X,A.q,A.by,A.l,A.e,A.cI,A.aq,A.aO,A.c_,A.bg,A.aJ,A.cc,A.at,A.cL,A.cG,A.aN,A.bh,A.aa,A.Q,A.cD,A.bK,A.aV,A.cz,A.cd,A.cV,A.J,A.c9,A.dl,A.dj,A.c4,A.N,A.c6,A.ax,A.w,A.c5,A.ch,A.cT,A.cj,A.aX,A.bA,A.bC,A.du,A.dr,A.d_,A.bT,A.b6,A.d0,A.O,A.r,A.ci,A.A,A.bo,A.cN,A.cg,A.cF,A.cv,A.x,A.cs,A.cH,A.dd])
q(J.bE,[J.bG,J.aQ,J.aT,J.aS,J.aU,J.aR,J.ab])
q(J.aT,[J.a0,J.o,A.ar,A.b_])
q(J.a0,[J.bU,J.au,J.a_])
r(J.bF,A.b5)
r(J.cA,J.o)
q(J.aR,[J.aP,J.bH])
q(A.q,[A.a4,A.c])
q(A.a4,[A.a9,A.bq])
r(A.bb,A.a9)
r(A.ba,A.bq)
r(A.P,A.ba)
q(A.l,[A.bJ,A.R,A.bI,A.bZ,A.bX,A.c8,A.bw,A.H,A.b8,A.bY,A.b7,A.bB])
r(A.av,A.e)
r(A.bz,A.av)
q(A.c,[A.I,A.ad,A.aW])
q(A.I,[A.ae,A.cb])
r(A.ce,A.bg)
q(A.ce,[A.ag,A.cf])
r(A.aL,A.aJ)
r(A.aK,A.at)
r(A.aM,A.aK)
r(A.b2,A.R)
q(A.aa,[A.cq,A.cr,A.cK,A.dL,A.dN,A.cX,A.cW,A.dw,A.d9,A.dX,A.dY,A.cy,A.cx,A.dP,A.dR,A.de,A.df,A.dg,A.dh,A.di,A.dz,A.dA,A.dC,A.dD,A.dT,A.dQ])
q(A.cK,[A.cJ,A.aI])
q(A.Q,[A.ac,A.ca])
q(A.cr,[A.dM,A.dx,A.dG,A.da,A.cE,A.dq,A.cP,A.cO,A.dp,A.dn,A.cw])
q(A.b_,[A.bL,A.as])
q(A.as,[A.bc,A.be])
r(A.bd,A.bc)
r(A.aY,A.bd)
r(A.bf,A.be)
r(A.aZ,A.bf)
q(A.aY,[A.bM,A.bN])
q(A.aZ,[A.bO,A.bP,A.bQ,A.bR,A.bS,A.b0,A.b1])
r(A.bi,A.c8)
q(A.cq,[A.cY,A.cZ,A.dk,A.d1,A.d5,A.d4,A.d3,A.d2,A.d8,A.d7,A.d6,A.cU,A.dE,A.dt,A.ds,A.dO,A.dB,A.dS])
r(A.b9,A.c6)
r(A.bn,A.aX)
r(A.aw,A.bn)
q(A.bA,[A.co,A.ct,A.cB])
q(A.bC,[A.cp,A.cC,A.cS,A.cR])
r(A.cQ,A.ct)
q(A.H,[A.b3,A.bD])
r(A.c7,A.bo)
q(A.d_,[A.n,A.B])
s(A.av,A.c_)
s(A.bq,A.e)
s(A.bc,A.e)
s(A.bd,A.aO)
s(A.be,A.e)
s(A.bf,A.aO)
s(A.bn,A.cj)})()
var v={G:typeof self!="undefined"?self:globalThis,typeUniverse:{eC:new Map(),tR:{},eT:{},tPV:{},sEA:[]},mangledGlobalNames:{b:"int",p:"double",fM:"num",d:"String",aD:"bool",r:"Null",f:"List",i:"Object",z:"Map",m:"JSObject"},mangledNames:{},types:["~()","r(m)","r()","~(@)","~(~())","r(@)","@()","~(d,@)","Y<r>(m)","@(@)","@(@,d)","@(d)","r(~())","r(@,a2)","~(b,@)","r(i,a2)","~(i?,i?)","z<d,d>(z<d,d>,d)","0&(d,b?)","~(d,d?)","~(B)","b(+item,matchPosition(x,B),+item,matchPosition(x,B))","x(+item,matchPosition(x,B))","d()","~(aD)","b(@,@)","x(z<d,@>)"],interceptorsByTag:null,leafTags:null,arrayRti:Symbol("$ti"),rttc:{"2;isMatch,text":(a,b)=>c=>c instanceof A.ag&&a.b(c.a)&&b.b(c.b),"2;item,matchPosition":(a,b)=>c=>c instanceof A.cf&&a.b(c.a)&&b.b(c.b)}}
A.ih(v.typeUniverse,JSON.parse('{"bU":"a0","au":"a0","a_":"a0","k0":"ar","bG":{"aD":[],"h":[]},"aQ":{"r":[],"h":[]},"aT":{"m":[]},"a0":{"m":[]},"o":{"f":["1"],"c":["1"],"m":[]},"bF":{"b5":[]},"cA":{"o":["1"],"f":["1"],"c":["1"],"m":[]},"aR":{"p":[]},"aP":{"p":[],"b":[],"h":[]},"bH":{"p":[],"h":[]},"ab":{"d":[],"h":[]},"a4":{"q":["2"]},"a9":{"a4":["1","2"],"q":["2"],"q.E":"2"},"bb":{"a9":["1","2"],"a4":["1","2"],"c":["2"],"q":["2"],"q.E":"2"},"ba":{"e":["2"],"f":["2"],"a4":["1","2"],"c":["2"],"q":["2"]},"P":{"ba":["1","2"],"e":["2"],"f":["2"],"a4":["1","2"],"c":["2"],"q":["2"],"e.E":"2","q.E":"2"},"bJ":{"l":[]},"bz":{"e":["b"],"f":["b"],"c":["b"],"e.E":"b"},"c":{"q":["1"]},"I":{"c":["1"],"q":["1"]},"ae":{"I":["2"],"c":["2"],"q":["2"],"I.E":"2","q.E":"2"},"av":{"e":["1"],"f":["1"],"c":["1"]},"aJ":{"z":["1","2"]},"aL":{"z":["1","2"]},"aK":{"at":["1"],"c":["1"]},"aM":{"at":["1"],"c":["1"]},"b2":{"R":[],"l":[]},"bI":{"l":[]},"bZ":{"l":[]},"bh":{"a2":[]},"bX":{"l":[]},"ac":{"Q":["1","2"],"z":["1","2"],"Q.V":"2"},"ad":{"c":["1"],"q":["1"],"q.E":"1"},"aW":{"c":["1"],"q":["1"],"q.E":"1"},"cd":{"eT":[]},"ar":{"m":[],"h":[]},"b_":{"m":[]},"bL":{"m":[],"h":[]},"as":{"C":["1"],"m":[]},"aY":{"e":["p"],"f":["p"],"C":["p"],"c":["p"],"m":[]},"aZ":{"e":["b"],"f":["b"],"C":["b"],"c":["b"],"m":[]},"bM":{"e":["p"],"f":["p"],"C":["p"],"c":["p"],"m":[],"h":[],"e.E":"p"},"bN":{"e":["p"],"f":["p"],"C":["p"],"c":["p"],"m":[],"h":[],"e.E":"p"},"bO":{"e":["b"],"f":["b"],"C":["b"],"c":["b"],"m":[],"h":[],"e.E":"b"},"bP":{"e":["b"],"f":["b"],"C":["b"],"c":["b"],"m":[],"h":[],"e.E":"b"},"bQ":{"e":["b"],"f":["b"],"C":["b"],"c":["b"],"m":[],"h":[],"e.E":"b"},"bR":{"e":["b"],"f":["b"],"C":["b"],"c":["b"],"m":[],"h":[],"e.E":"b"},"bS":{"e":["b"],"f":["b"],"C":["b"],"c":["b"],"m":[],"h":[],"e.E":"b"},"b0":{"e":["b"],"f":["b"],"C":["b"],"c":["b"],"m":[],"h":[],"e.E":"b"},"b1":{"e":["b"],"f":["b"],"C":["b"],"c":["b"],"m":[],"h":[],"e.E":"b"},"c8":{"l":[]},"bi":{"R":[],"l":[]},"N":{"l":[]},"b9":{"c6":["1"]},"w":{"Y":["1"]},"e":{"f":["1"],"c":["1"]},"Q":{"z":["1","2"]},"aX":{"z":["1","2"]},"aw":{"z":["1","2"]},"at":{"c":["1"]},"ca":{"Q":["d","@"],"z":["d","@"],"Q.V":"@"},"cb":{"I":["d"],"c":["d"],"q":["d"],"I.E":"d","q.E":"d"},"f":{"c":["1"]},"bw":{"l":[]},"R":{"l":[]},"H":{"l":[]},"b3":{"l":[]},"bD":{"l":[]},"b8":{"l":[]},"bY":{"l":[]},"b7":{"l":[]},"bB":{"l":[]},"bT":{"l":[]},"b6":{"l":[]},"ci":{"a2":[]},"bo":{"c1":[]},"cg":{"c1":[]},"c7":{"c1":[]},"hw":{"f":["b"],"c":["b"]},"hT":{"f":["b"],"c":["b"]},"hS":{"f":["b"],"c":["b"]},"hu":{"f":["b"],"c":["b"]},"hQ":{"f":["b"],"c":["b"]},"hv":{"f":["b"],"c":["b"]},"hR":{"f":["b"],"c":["b"]},"hr":{"f":["p"],"c":["p"]},"hs":{"f":["p"],"c":["p"]}}'))
A.ig(v.typeUniverse,JSON.parse('{"aO":1,"c_":1,"av":1,"bq":2,"aJ":2,"aK":1,"bK":1,"aV":1,"as":1,"ch":1,"cj":2,"aX":2,"bn":2,"bA":2,"bC":2}'))
var u={f:"\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\u03f6\x00\u0404\u03f4 \u03f4\u03f6\u01f6\u01f6\u03f6\u03fc\u01f4\u03ff\u03ff\u0584\u03ff\u03ff\u03ff\u03ff\u03ff\u03ff\u03ff\u03ff\u03ff\u03ff\u05d4\u01f4\x00\u01f4\x00\u0504\u05c4\u03ff\u03ff\u03ff\u03ff\u03ff\u03ff\u03ff\u03ff\u03ff\u03ff\u03ff\u03ff\u03ff\u03ff\u03ff\u03ff\u03ff\u03ff\u03ff\u03ff\u03ff\u03ff\u03ff\u03ff\u03ff\u03ff\u0400\x00\u0400\u0200\u03f7\u0200\u03ff\u03ff\u03ff\u03ff\u03ff\u03ff\u03ff\u03ff\u03ff\u03ff\u03ff\u03ff\u03ff\u03ff\u03ff\u03ff\u03ff\u03ff\u03ff\u03ff\u03ff\u03ff\u03ff\u03ff\u03ff\u03ff\u0200\u0200\u0200\u03f7\x00",c:"Error handler must accept one Object or one Object and a StackTrace as arguments, and return a value of the returned future's type",p:"M360-240q-33 0-56.5-23.5T280-320v-480q0-33 23.5-56.5T360-880h360q33 0 56.5 23.5T800-800v480q0 33-23.5 56.5T720-240H360Zm0-80h360v-480H360v480ZM200-80q-33 0-56.5-23.5T120-160v-560h80v560h440v80H200Zm160-240v-480 480Z"}
var t=(function rtii(){var s=A.bt
return{U:s("c<@>"),Q:s("l"),Z:s("k_"),M:s("o<x>"),O:s("o<m>"),f:s("o<i>"),r:s("o<+item,matchPosition(x,B)>"),F:s("o<+isMatch,text(aD,d)>"),s:s("o<d>"),b:s("o<@>"),t:s("o<b>"),T:s("aQ"),m:s("m"),g:s("a_"),p:s("C<@>"),j:s("f<@>"),a:s("z<d,@>"),V:s("ae<+item,matchPosition(x,B),x>"),P:s("r"),K:s("i"),L:s("k1"),e:s("+()"),d:s("eT"),l:s("a2"),N:s("d"),k:s("h"),_:s("R"),o:s("au"),h:s("aw<d,d>"),R:s("c1"),c:s("w<@>"),y:s("aD"),i:s("p"),z:s("@"),v:s("@(i)"),C:s("@(i,a2)"),S:s("b"),W:s("Y<r>?"),A:s("m?"),X:s("i?"),w:s("d?"),u:s("aD?"),I:s("p?"),x:s("b?"),B:s("fM?"),H:s("fM"),n:s("~")}})();(function constants(){var s=hunkHelpers.makeConstList
B.z=J.bE.prototype
B.c=J.o.prototype
B.b=J.aP.prototype
B.a=J.ab.prototype
B.A=J.a_.prototype
B.B=J.aT.prototype
B.m=A.b1.prototype
B.n=J.bU.prototype
B.i=J.au.prototype
B.ak=new A.cp()
B.o=new A.co()
B.j=function getTagFallback(o) {
  var s = Object.prototype.toString.call(o);
  return s.substring(8, s.length - 1);
}
B.p=function() {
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
B.v=function(getTagFallback) {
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
B.q=function(hooks) {
  if (typeof dartExperimentalFixupGetTag != "function") return hooks;
  hooks.getTag = dartExperimentalFixupGetTag(hooks.getTag);
}
B.u=function(hooks) {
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
B.t=function(hooks) {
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
B.r=function(hooks) {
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
B.k=function(hooks) { return hooks; }

B.w=new A.cB()
B.x=new A.bT()
B.f=new A.cI()
B.d=new A.cQ()
B.y=new A.cS()
B.e=new A.cT()
B.h=new A.ci()
B.C=new A.cC(null)
B.D=new A.n(0,"accessor")
B.E=new A.n(1,"constant")
B.P=new A.n(2,"constructor")
B.T=new A.n(3,"class_")
B.U=new A.n(4,"dynamic")
B.V=new A.n(5,"enum_")
B.W=new A.n(6,"extension")
B.X=new A.n(7,"extensionType")
B.Y=new A.n(8,"function")
B.Z=new A.n(9,"library")
B.F=new A.n(10,"method")
B.G=new A.n(11,"mixin")
B.H=new A.n(12,"never")
B.I=new A.n(13,"package")
B.J=new A.n(14,"parameter")
B.K=new A.n(15,"prefix")
B.L=new A.n(16,"property")
B.M=new A.n(17,"sdk")
B.N=new A.n(18,"topic")
B.O=new A.n(19,"topLevelConstant")
B.Q=new A.n(20,"topLevelProperty")
B.R=new A.n(21,"typedef")
B.S=new A.n(22,"typeParameter")
B.l=s([B.D,B.E,B.P,B.T,B.U,B.V,B.W,B.X,B.Y,B.Z,B.F,B.G,B.H,B.I,B.J,B.K,B.L,B.M,B.N,B.O,B.Q,B.R,B.S],A.bt("o<n>"))
B.a_=s([],t.F)
B.a1={}
B.a0=new A.aL(B.a1,[],A.bt("aL<d,d>"))
B.a2={input:0,textarea:1}
B.a3=new A.aM(B.a2,2,A.bt("aM<d>"))
B.a4=A.L("jW")
B.a5=A.L("jX")
B.a6=A.L("hr")
B.a7=A.L("hs")
B.a8=A.L("hu")
B.a9=A.L("hv")
B.aa=A.L("hw")
B.ab=A.L("i")
B.ac=A.L("hQ")
B.ad=A.L("hR")
B.ae=A.L("hS")
B.af=A.L("hT")
B.ag=new A.cR(!1)
B.ah=new A.B(0,"isExactly")
B.ai=new A.B(1,"startsWith")
B.aj=new A.B(2,"contains")})();(function staticFields(){$.db=null
$.ai=A.j([],t.f)
$.eP=null
$.eQ=null
$.eG=null
$.eF=null
$.fK=null
$.fH=null
$.fP=null
$.dH=null
$.dU=null
$.ex=null
$.dc=A.j([],A.bt("o<f<i>?>"))
$.aA=null
$.br=null
$.bs=null
$.eq=!1
$.v=B.e
$.es=10
$.dF=0
$.a7=A.e5(t.N,t.m)})();(function lazyInitializers(){var s=hunkHelpers.lazyFinal
s($,"jZ","fT",()=>A.dJ("_$dart_dartClosure"))
s($,"jY","dZ",()=>A.dJ("_$dart_dartClosure_dartJSInterop"))
s($,"km","h9",()=>A.j([new J.bF()],A.bt("o<b5>")))
s($,"k3","fU",()=>A.S(A.cM({
toString:function(){return"$receiver$"}})))
s($,"k4","fV",()=>A.S(A.cM({$method$:null,
toString:function(){return"$receiver$"}})))
s($,"k5","fW",()=>A.S(A.cM(null)))
s($,"k6","fX",()=>A.S(function(){var $argumentsExpr$="$arguments$"
try{null.$method$($argumentsExpr$)}catch(r){return r.message}}()))
s($,"k9","h_",()=>A.S(A.cM(void 0)))
s($,"ka","h0",()=>A.S(function(){var $argumentsExpr$="$arguments$"
try{(void 0).$method$($argumentsExpr$)}catch(r){return r.message}}()))
s($,"k8","fZ",()=>A.S(A.eY(null)))
s($,"k7","fY",()=>A.S(function(){try{null.$method$}catch(r){return r.message}}()))
s($,"kc","h2",()=>A.S(A.eY(void 0)))
s($,"kb","h1",()=>A.S(function(){try{(void 0).$method$}catch(r){return r.message}}()))
s($,"kd","eA",()=>A.hY())
s($,"kj","h8",()=>A.hH(4096))
s($,"kh","h6",()=>new A.dt().$0())
s($,"ki","h7",()=>new A.ds().$0())
s($,"ke","h3",()=>A.hG(A.iR(A.j([-2,-2,-2,-2,-2,-2,-2,-2,-2,-2,-2,-2,-2,-2,-2,-2,-2,-2,-2,-2,-2,-2,-2,-2,-2,-2,-2,-2,-2,-2,-2,-2,-2,-2,-2,-2,-2,-1,-2,-2,-2,-2,-2,62,-2,62,-2,63,52,53,54,55,56,57,58,59,60,61,-2,-2,-2,-1,-2,-2,-2,0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,-2,-2,-2,-2,63,-2,26,27,28,29,30,31,32,33,34,35,36,37,38,39,40,41,42,43,44,45,46,47,48,49,50,51,-2,-2,-2,-2,-2],t.t))))
s($,"kf","h4",()=>A.eU("^[\\-\\.0-9A-Z_a-z~]*$",!0))
s($,"kg","h5",()=>typeof URLSearchParams=="function")
s($,"kk","e_",()=>A.fN(B.ab))
s($,"kl","bv",()=>new A.dB().$0())})();(function nativeSupport(){!function(){var s=function(a){var m={}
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
hunkHelpers.setOrUpdateInterceptorsByTag({ArrayBuffer:A.ar,SharedArrayBuffer:A.ar,ArrayBufferView:A.b_,DataView:A.bL,Float32Array:A.bM,Float64Array:A.bN,Int16Array:A.bO,Int32Array:A.bP,Int8Array:A.bQ,Uint16Array:A.bR,Uint32Array:A.bS,Uint8ClampedArray:A.b0,CanvasPixelArray:A.b0,Uint8Array:A.b1})
hunkHelpers.setOrUpdateLeafTags({ArrayBuffer:true,SharedArrayBuffer:true,ArrayBufferView:false,DataView:true,Float32Array:true,Float64Array:true,Int16Array:true,Int32Array:true,Int8Array:true,Uint16Array:true,Uint32Array:true,Uint8ClampedArray:true,CanvasPixelArray:true,Uint8Array:false})
A.as.$nativeSuperclassTag="ArrayBufferView"
A.bc.$nativeSuperclassTag="ArrayBufferView"
A.bd.$nativeSuperclassTag="ArrayBufferView"
A.aY.$nativeSuperclassTag="ArrayBufferView"
A.be.$nativeSuperclassTag="ArrayBufferView"
A.bf.$nativeSuperclassTag="ArrayBufferView"
A.aZ.$nativeSuperclassTag="ArrayBufferView"})()
Function.prototype.$0=function(){return this()}
Function.prototype.$1=function(a){return this(a)}
Function.prototype.$2=function(a,b){return this(a,b)}
Function.prototype.$1$1=function(a){return this(a)}
Function.prototype.$3=function(a,b,c){return this(a,b,c)}
Function.prototype.$4=function(a,b,c,d){return this(a,b,c,d)}
Function.prototype.$5=function(a,b,c,d,e){return this(a,b,c,d,e)}
Function.prototype.$6=function(a,b,c,d,e,f){return this(a,b,c,d,e,f)}
Function.prototype.$1$0=function(){return this()}
convertAllToFastObject(w)
convertToFastObject($);(function(a){if(typeof document==="undefined"){a(null)
return}if(typeof document.currentScript!="undefined"){a(document.currentScript)
return}var s=document.scripts
function onLoad(b){for(var q=0;q<s.length;++q){s[q].removeEventListener("load",onLoad,false)}a(b.target)}for(var r=0;r<s.length;++r){s[r].addEventListener("load",onLoad,false)}})(function(a){v.currentScript=a
var s=A.jP
if(typeof dartMainRunner==="function"){dartMainRunner(s,[])}else{s([])}})})()
//# sourceMappingURL=docs.dart.js.map
