#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std;
using u64=uint64_t; using i64=int64_t; using i128=__int128_t;
struct Field {
 int n,q=1, top, reduction; vector<int> lg,ex,neg; int addtab[125][125]{};
 Field(int n_,int red):n(n_),reduction(red){
  for(int i=0;i<n;i++)q*=5;
  top=q/5;
  for(int a=0;a<125;a++)for(int b=0;b<125;b++){int x=a,y=b,z=0,p=1;for(int i=0;i<3;i++){z+=((x%5+y%5)%5)*p;x/=5;y/=5;p*=5;}addtab[a][b]=z;}
  neg.resize(q);for(int a=0;a<q;a++){int x=a,z=0,p=1;for(int i=0;i<n;i++){z+=((5-x%5)%5)*p;x/=5;p*=5;}neg[a]=z;}
  vector<int> factors;int t=q-1;for(int p=2;p*p<=t;p++)if(t%p==0){factors.push_back(p);while(t%p==0)t/=p;}if(t>1)factors.push_back(t);
  int g=0;for(int a=2;a<q;a++){bool good=rawpow(a,q-1)==1;for(int p:factors)if(rawpow(a,(q-1)/p)==1)good=false;if(good){g=a;break;}}assert(g);
  lg.assign(q,-1);ex.resize(2*(q-1));int a=1;for(int j=0;j<q-1;j++){assert(lg[a]==-1);lg[a]=j;ex[j]=ex[j+q-1]=a;a=rawmul(a,g);}assert(a==1);cerr<<"field q="<<q<<" generator="<<g<<"\n";
 }
 int add(int a,int b)const{int z=addtab[a%125][b%125];if(n>3){a/=125;b/=125;z+=125*addtab[a%125][b%125];if(n>6)z+=15625*addtab[a/125][b/125];}return z;}
 int rawmul(int a,int b)const{int z=0;while(b){int d=b%5;b/=5;for(int j=0;j<d;j++)z=add(z,a);int k=a/top;a=(a%top)*5;for(int j=0;j<k;j++)a=add(a,reduction);}return z;}
 int rawpow(int a,int k)const{int z=1;while(k){if(k&1)z=rawmul(z,a);a=rawmul(a,a);k>>=1;}return z;}
 int mul(int a,int b)const{return a&&b?ex[lg[a]+lg[b]]:0;}
 int pow(int a,int k)const{return a?ex[(i64(lg[a])*k)%(q-1)]:0;}
 int div(int a,int b)const{assert(b);return a?ex[lg[a]+q-1-lg[b]]:0;}
 int chi(int a)const{return a?1-2*(lg[a]&1):0;}
};
template<uint32_t P> uint32_t mpow(uint32_t a,u64 n){u64 z=1,b=a;while(n){if(n&1)z=z*b%P;b=b*b%P;n>>=1;}return z;}
template<uint32_t P> void fft(vector<uint32_t>& a,int q){
 uint32_t root=mpow<P>(2,(P-1)/5); assert(root!=1&&mpow<P>(root,5)==1);
 uint32_t w[5][5];for(int i=0;i<5;i++)for(int j=0;j<5;j++)w[i][j]=mpow<P>(root,(i*j)%5);
 for(int stride=1;stride<q;stride*=5)for(int base=0;base<q;base+=5*stride)for(int j=0;j<stride;j++){
  uint32_t v[5],r[5];for(int k=0;k<5;k++)v[k]=a[base+j+k*stride];
  for(int k=0;k<5;k++){u64 s=0;for(int h=0;h<5;h++)s+=u64(v[h])*w[k][h];r[k]=s%P;}
  for(int k=0;k<5;k++)a[base+j+k*stride]=r[k];
 }
}
template<uint32_t P> uint32_t calc(const Field& f,const vector<int>& R,const vector<int>& B){int q=f.q;vector<uint32_t> a(q),b(q),c(q);for(int i=0;i<q;i++){a[i]=R[i];b[i]=(B[i]+i64(P))%P;c[i]=(f.chi(i)+i64(P))%P;}fft<P>(a,q);fft<P>(b,q);fft<P>(c,q);u64 s=0;for(int i=0;i<q;i++){s=(s+u64(a[f.neg[i]])*b[i]%P*c[i]%P)%P;}return (s*mpow<P>(q,P-2)+q)%P;}
i64 run(int n,int red,bool brute){Field f(n,red);int q=f.q;vector<int> R(q),B(q),du(q);for(int t=0;t<q;t++){int u=f.add(f.add(f.pow(t,7),f.mul(3,f.pow(t,5))),f.add(f.mul(4,f.pow(t,3)),f.mul(3,t)));R[u]++;du[t]=u;}
 for(int x=0;x<q;x++){int a=f.add(x,2),b=f.add(f.add(f.pow(x,3),x),1);if(a)B[f.div(f.neg[b],a)]+=f.chi(a);else assert(f.chi(b)==1);}
 vector<int> hist(q+1);i64 sum=0;for(int r:R){hist[r]++;sum+=r;}assert(sum==q);cerr<<"fiber hist:";for(int i=0;i<=q;i++)if(hist[i])cerr<<" "<<i<<":"<<hist[i];cerr<<"\n";
 constexpr uint32_t p=1000000021,p2=1000000181;uint32_t r=calc<p>(f,R,B),s=calc<p2>(f,R,B);i64 k=(i128((s+i64(p2)-r)%p2)*mpow<p2>(p,p2-2))%p2;i64 M=i64(p)*p2; i64 S=r+i64(p)*k;if(S>M/2)S-=M;assert(abs(S)<=i64(q)*q);assert(i128(M)>2*i128(q)*q);
 cout<<"n="<<n<<" q="<<q<<" residues="<<r<<","<<s<<" S="<<S<<" Smod7="<<(S%7+7)%7<<" S-q="<<S-q<<"\n"<<flush;
 if(brute){i64 direct=0;for(int t=0;t<q;t++)for(int x=0;x<q;x++)direct+=f.chi(f.add(f.mul(f.add(x,2),du[t]),f.add(f.add(f.pow(x,3),x),1)));assert(direct==S);cout<<"direct check PASS "<<direct<<"\n";}
 return S;}
int main(){run(1,0,true);run(3,1+2*5+4*25,true);run(6,23,false); i64 a=run(9,2501,false),b=run(9,1877,false); assert(a==b); cout<<"independent field presentation PASS\n";}
