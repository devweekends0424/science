"""Integer spot checks of R5 support identities; no field count or CAS."""
import json, math
q=7
chi=[0]+[1 if a in (1,2,4) else -1 for a in range(1,q)]
sq=[sum(chi[i]*chi[(j-i)%q] for i in range(q)) for j in range(q)]
assert sq==[-6]+[1]*6
perms={}
for b in range(1,q):
    arr=[(b*i)%q for i in range(1,q)]
    sig=(-1)**sum(arr[j]>arr[k] for j in range(len(arr)) for k in range(j+1,len(arr)))
    assert sig==chi[b]
    perms[b]=sig
def D(v): return 4*(v+1)**3+27*(2*v+1)**2
assert [D(0),D(2),D(-2)]==[31,783,239]
rad=3*7*29*239
assert -7*D(2)*D(-2)==-9*rad and rad==145551
print(json.dumps({"gauss_convolution":sq,"cyclotomic_permutation_sign":perms,
 "D_at_0_plus2_minus2":[D(0),D(2),D(-2)],"resultant_at_0":D(0)**2,
 "resultant_at_1":D(2)*D(-2),"fixed_squareclass_representative":-rad},indent=2))
