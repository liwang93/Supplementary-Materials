*Title: Does the digital divide hinder the formation of the middle class? Evidence from Chinese household data

//Table2
sum Mid1 Digital_divide Age Age2 Gender Marry Healthy Edu_mean Gov Lnhouse Lnfinance Famsize Entre Finance Employ

//Fig.2
mean Mid1 Digital_divide if Internet == 1
est sto mean1
mean Mid1 Digital_divide if Internet == 0
est sto mean0
coefplot mean1 mean0, recast(bar) barw(0.15) finten(60) vertical ylabel(,labsize(small)) xlabel(,labsize(small)) nolabel ciopts(recast(rcap)) citop graphregion(color(white))

//Fig.3
binscatterhist middle_class digital_divide, histogram(middle_class digital_divide)

//Fig.4
correlate Mid1 Digital_divide Age Gender Marry Healthy Edu_mean Gov Lnhouse Lnfinance Famsize
matrix Z=r(C)
heatplot Z,color(Blues) ylabel(,labsize(small)) xlabel(,labsize(small) angle(45)) values(size(vsmall) format(%7.2f)) scheme(s1mono)

//Table3
probit Mid1 Digital_divide,r nolog
margins, dydx(*)

probit Mid1 Digital_divide Age Age2 Gender Marry Healthy,r nolog
margins, dydx(*)

probit Mid1 Digital_divide Age Age2 Gender Marry Healthy Edu_mean Gov Lnhouse Lnfinance Famsize,r nolog
margins, dydx(*)

probit Mid1 Digital_divide Age Age2 Gender Marry Healthy Edu_mean Gov Lnhouse Lnfinance Famsize i.year,r nolog
margins, dydx(*)

probit Mid1 Digital_divide Age Age2 Gender Marry Healthy Edu_mean Gov Lnhouse Lnfinance Famsize i.year i.provcd,r nolog
margins, dydx(*)

//Table4
probit Entre Digital_divide Age Age2 Gender Marry Healthy Edu_mean Gov Lnhouse Lnfinance Famsize i.year i.provcd,r nolog
margins, dydx(*)

probit Mid1 Digital_divide Entre Age Age2 Gender Marry Healthy Edu_mean Gov Lnhouse Lnfinance Famsize i.year i.provcd,r nolog
margins, dydx(*)

probit Finance Digital_divide Age Age2 Gender Marry Healthy Edu_mean Gov Lnhouse Lnfinance Famsize i.year i.provcd,r nolog
margins, dydx(*)

probit Mid1 Digital_divide Finance Age Age2 Gender Marry Healthy Edu_mean Gov Lnhouse Lnfinance Famsize i.year i.provcd,r nolog
margins, dydx(*)

reg Employ Digital_divide Age Age2 Gender Marry Healthy Edu_mean Gov Lnhouse Lnfinance Famsize i.year i.provcd,r

probit Mid1 Digital_divide Employ Age Age2 Gender Marry Healthy Edu_mean Gov Lnhouse Lnfinance Famsize i.year i.provcd,r nolog
margins, dydx(*)

//Table5
probit Mid1 Digital_divide Digital_divide_East East Age Age2 Gender Marry Healthy Edu_mean Gov Lnhouse Lnfinance Famsize i.year i.provcd,r nolog
margins, dydx(*)

probit Mid1 Digital_divide Digital_divide_Urban Urban Age Age2 Gender Marry Healthy Edu_mean Gov Lnhouse Lnfinance Famsize i.year i.provcd,r nolog
margins, dydx(*)

probit Mid1 Digital_divide Digital_divide_Low_edu Low_edu Age Age2 Gender Marry Healthy Gov Lnhouse Lnfinance Famsize i.year i.provcd,r nolog
margins, dydx(*)

probit Mid1 Digital_divide Digital_divide_Old Old Age Age2 Gender Marry Healthy Edu_mean Gov Lnhouse Lnfinance Famsize i.year i.provcd,r nolog
margins, dydx(*)

//Table6
ivreg2 Mid1 Age Age2 Gender Marry Healthy Edu_mean Gov Lnhouse Lnfinance Famsize (Digital_divide = Digital_divide_IV) i.year i.region,r first

ivprobit Mid1 Age Age2 Gender Marry Healthy Edu_mean Gov Lnhouse Lnfinance Famsize (Digital_divide = Digital_divide_IV) i.year i.region,first twostep

//Table7
eregress Mid1 Age Age2 Gender Marry Healthy Edu_mean Gov Lnhouse Lnfinance Famsize i.year i.region, endog(Digital_divide = Digital_divide_IV)

eprobit Mid1 Age Age2 Gender Marry Healthy Edu_mean Gov Lnhouse Lnfinance Famsize i.year i.region, endog(Digital_divide = Digital_divide_IV)

//Table9
global Y Mid1
global X Age Age2 Gender Marry Healthy Edu_mean Gov Lnhouse Lnfinance Famsize i.year i.provcd
global D Digital_divide
set seed 42
ddml init partial, kfolds(5)
ddml E[Y|X]: pystacked $Y $X, type(reg) method(rf)
ddml E[D|X]: pystacked $D $X, type(reg) method(rf)
ddml crossfit
ddml estimate, robust

probit Mid2 Digital_divide Age Age2 Gender Marry Healthy Edu_mean Gov Lnhouse Lnfinance Famsize i.year i.provcd,r nolog
margins, dydx(*)

global Y Mid2
global X Age Age2 Gender Marry Healthy Edu_mean Gov Lnhouse Lnfinance Famsize i.year i.provcd
global D Digital_divide
set seed 42
ddml init partial, kfolds(5)
ddml E[Y|X]: pystacked $Y $X, type(reg) method(rf)
ddml E[D|X]: pystacked $D $X, type(reg) method(rf)
ddml crossfit
ddml estimate, robust

probit Mid3 Digital_divide Age Age2 Gender Marry Healthy Edu_mean Gov Lnhouse Lnfinance Famsize i.year i.provcd,r nolog
margins, dydx(*)

global Y Mid3
global X Age Age2 Gender Marry Healthy Edu_mean Gov Lnhouse Lnfinance Famsize i.year i.provcd
global D Digital_divide
set seed 42
ddml init partial, kfolds(5)
ddml E[Y|X]: pystacked $Y $X, type(reg) method(rf)
ddml E[D|X]: pystacked $D $X, type(reg) method(rf)
ddml crossfit
ddml estimate, robust

probit Mid4 Digital_divide Age Age2 Gender Marry Healthy Edu_mean Gov Lnhouse Lnfinance Famsize i.year i.provcd,r nolog
margins, dydx(*)

global Y Mid4
global X Age Age2 Gender Marry Healthy Edu_mean Gov Lnhouse Lnfinance Famsize i.year i.provcd
global D Digital_divide
set seed 42
ddml init partial, kfolds(5)
ddml E[Y|X]: pystacked $Y $X, type(reg) method(rf)
ddml E[D|X]: pystacked $D $X, type(reg) method(rf)
ddml crossfit
ddml estimate, robust