Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=222.66.158.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796287949;
	b=uZUkbXnzSPKS3gv7Fo3WB63P/cvI5wjoIvzgweiRQxEtiixj2b5qbs2anqfqHmSBy4EV
	 xfWLL8O6v8/94JxLqlD8L75+Hx8EF/BJDTTVyFC9dnJIe9DWFRoiDyxXGJ5Vqzs41Re1c
	 Jc66ljjpUR9Yt03OB4gbEF3FMahdgV+DGWC8VG91LgS+as/aM4UsLn4r3xDUvebgNSY/d
	 t/MJMpDI8eeRdp43y/eLQL4cmJHkE/ABPRsF4YGqMGVShShQiYxVw+COsZhWdstx+gxZk
	 qB+00Pb/n8OX+E7WY0Oh6AoArOKnKVWdc5LBdEiqHO7h1RBE3p+4rXRNhQNcewJ9Xhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796287949;
	h=DMARC-Filter:Received:Received:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-exchange-messagesentrepresentingtype:
	 x-ms-exchange-transport-fromentityheader:x-originating-ip:
	 Content-Type:Content-ID:Content-Transfer-Encoding:MIME-Version:X-MAIL:
	 DKIM-Signature;
	bh=qZyn2q4HB8ednfdP2qq6V7c/fUY8t3gP3rK7YE/Pu8k=;
	b=q3CFAsq3PrWFwR3uE8fzyKwfNQEhTHuSu4qHN2FKUQNyfFTLwnwQt0HtjRViIx6FEjMy
	 kFep8YZhN+R3DV1JFwasZNXPjPK1VrpufjzhbtJ6MDNmL2w3QKQ47qi8NM0rL6qCMaRe8
	 kM/KsnJMMI/zNpTdee1yik0O1+ILLeAKTvl2SIB646T0RQtfUfQIOCUAaSFqj6D3UHGwR
	 ktWmr2E3fBrRr5QACMek3Xp1gzcyUG+H6xRxwn5e5GFwGd1zBvhJDM8l9n6T8liL0TAFW
	 Penlw+MB9dLPSSCo3L3w8SlSxqbRZ72C94/qGGKyXUu9giZqOvvzCbWs3EYywuDwqHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=unisoc.com;
	spf=pass smtp.mailfrom=unisoc.com;
	dkim=pass header.d=unisoc.com header.i=@unisoc.com header.a=rsa-sha256 header.s=default header.b=wOMjwb94;
	arc=none smtp.remote-ip=222.66.158.135
Received: from SHSQR01.spreadtrum.com (unknown [222.66.158.135])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 948EC606A32C
	for <dm-devel@lists.linux.dev>; Thu,  3 Dec 2026 08:52:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 948EC606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=unisoc.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=unisoc.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=unisoc.com header.i=@unisoc.com header.a=rsa-sha256 header.s=default header.b=wOMjwb94
Received: from dlp.unisoc.com ([10.29.3.83])
	by SHSQR01.spreadtrum.com with ESMTPS id 6B38ppqK079440
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NO);
	Thu, 3 Dec 2026 16:51:51 +0800 (+08)
	(envelope-from weijiang.zhou@unisoc.com)
Received: from SHDLP.spreadtrum.com (unknown [10.29.3.65])
	by dlp.unisoc.com (SkyGuard) with ESMTPS id 4jg7f43pBBz1VVX;
	Thu,  3 Dec 2026 16:51:40 +0800 (CST)
Received: from zeshmbx08.spreadtrum.com (10.29.3.106) by
 zeshmbx11.spreadtrum.com (10.29.3.65) with Microsoft SMTP Server (TLS) id
 15.0.1497.48; Thu, 3 Dec 2026 16:51:51 +0800
Received: from zeshmbx08.spreadtrum.com ([fe80::e01e:2441:3a50:dadb]) by
 zeshmbx08.spreadtrum.com ([fe80::e01e:2441:3a50:dadb%17]) with mapi id
 15.00.1497.048; Thu, 3 Dec 2026 16:51:51 +0800
From: =?utf-8?B?5ZGo5Lyf5rGfIChXZWlqaWFuZyBaaG91KQ==?=
	<weijiang.zhou@unisoc.com>
To: Eric Biggers <ebiggers@kernel.org>, Mikulas Patocka <mpatocka@redhat.com>
CC: "dm-devel@lists.linux.dev" <dm-devel@lists.linux.dev>,
        "samitolvanen@google.com" <samitolvanen@google.com>,
        "agk@redhat.com"
	<agk@redhat.com>,
        "snitzer@kernel.org" <snitzer@kernel.org>,
        "bmarzins@redhat.com" <bmarzins@redhat.com>,
        =?utf-8?B?6YeR57qi5a6HIChIb25neXUgSmluKQ==?= <hongyu.jin@unisoc.com>,
        =?utf-8?B?5ZC056Wl56aEIChYaWFuZ2x1IFd1KQ==?= <Xianglu.Wu@unisoc.com>,
        =?utf-8?B?5ZC05ZGo6ZWcIChKdXN0aW4gV3Up?= <Justin.Wu@unisoc.com>,
        =?utf-8?B?6IC/5oWI54aZIChDaXhpIEdlbmcvMTAwMzkp?= <Cixi.Geng1@unisoc.com>
Subject: [RFC PATCH v2 4/4] dm-verity: avoid corruption policy during FEC
 erasure lookup
Thread-Topic: [RFC PATCH v2 4/4] dm-verity: avoid corruption policy during FEC
 erasure lookup
Thread-Index: AQHdgwOJiaK5mJHv30inbF5nTdhaOg==
Date: Thu, 3 Dec 2026 08:51:51 +0000
Message-ID: <5ed6256f312c6e4408bef5ea2916216a@zeshmbx08.spreadtrum.com>
References: <27b2dc50d3bb497ea3f3f84e7e4b271c@zeshmbx08.spreadtrum.com>
	<5188c1e8-c08a-2a56-7e4c-1d84aba4df35@redhat.com>
	<179436615557.34024.8414792860115638345@unisoc.com>
	<c610cc13-cffb-45eb-6750-40a814d60efd@redhat.com>
	<CABCJKucwN7yMAp_cgcyJaFJ=XjKPz-rZ5wc=nKe53Dk2dURVQg@mail.gmail.com>
	<20261113053639.GA76778@sol>
	<6b4ac19a42ce4297ae89ae0ae2fea674@zeshmbx08.spreadtrum.com>
	<f43b60591b5d49a4b815c5442233f105@zeshmbx08.spreadtrum.com>
	<20261202190429.GC338490@google.com>
	<35bcc428f6c0956f414a394d333e8e63@zeshmbx08.spreadtrum.com>
In-Reply-To: <35bcc428f6c0956f414a394d333e8e63@zeshmbx08.spreadtrum.com>
Accept-Language: zh-CN, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-exchange-messagesentrepresentingtype: 1
x-ms-exchange-transport-fromentityheader: Hosted
Content-Type: text/plain; charset="utf-8"
Content-ID: <92E713571399794C8215E6F40B6B2E7C@unisoc.com>
Content-Transfer-Encoding: base64
X-Mailing-List: dm-devel@lists.linux.dev
List-Id: <dm-devel.lists.linux.dev>
List-Post: <mailto:dm-devel@lists.linux.dev>
List-Help: <mailto:dm-devel+help@lists.linux.dev>
List-Subscribe: <mailto:dm-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:dm-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:dm-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-MAIL:SHSQR01.spreadtrum.com 6B38ppqK079440
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=unisoc.com;
	s=default; t=1796287944;
	bh=qZyn2q4HB8ednfdP2qq6V7c/fUY8t3gP3rK7YE/Pu8k=;
	h=From:To:CC:Subject:Date:References:In-Reply-To;
	b=wOMjwb945+5t1MHZNkG4RY6bdsBjY3D2pEDa4cwxezVekrWyxhffOjIkZVoc5TOWV
	 N96PMEyl7ubtc/wiPNVVxRzVLX+ym21Lam8OLQrGKMOM0TcXjdRSs5GMPdQsIpCaS/
	 9HeBTYkcfWYrXSgZQ7ADygREX0ewQSI8qg/l3PcBGDt4XhwpDW3GxS3B0YnSzeUIkx
	 6rE0FR9vgcRlhhepCnxF5OWd76PTePTboLdVwiKp6O/Wx7y2l0yLuoFzMFDjOm1S0a
	 1dCxhrTfSR29HkTAb4PeshlP4TxBmbCoAKS0YVtBoML1VrJX0/zjYDU7NayYkDRNSh
	 Xyl8QGUL1ahXg==

ZmVjX3JlYWRfYnVmcygpIHdhbGtzIHRoZSBoYXNoIHRyZWUgdGhyb3VnaCB2ZXJpdHlfaGFzaF9m
b3JfYmxvY2soKQpvbmx5IHRvIGZpbmQgb3V0IHdoaWNoIGJsb2NrcyBvZiB0aGUgUlMgY29kZXdv
cmQgYXJlIGVyYXN1cmVzLiAgVGhhdAp3YWxrIGlzIHNwZWN1bGF0aXZlOiBhIHZlcmlmaWNhdGlv
biBmYWlsdXJlIG9ubHkgbWVhbnMgdGhhdCBlcmFzdXJlCmluZm9ybWF0aW9uIGlzIHVuYXZhaWxh
YmxlLCB5ZXQgaXQgZ29lcyB0aHJvdWdoIHZlcml0eV9oYW5kbGVfZXJyKCksIHNvCmFuIEkvTyBl
cnJvciBkdXJpbmcgdGhlIHdhbGsgdHJpZ2dlcnMgdGhlIGNvcnJ1cHRpb24gcG9saWN5IC0gYSBy
ZXN0YXJ0Cm9yIHBhbmljIC0gaW5zdGVhZCBvZiBkZWdyYWRpbmcgdG8gY29ycmVjdGlvbiB3aXRo
b3V0IGVyYXN1cmUKaW5mb3JtYXRpb24uCgpBZGQgYSBwZXItSS9PIGVyYXN1cmUgbG9va3VwIGZs
YWcgdG8gZG1fdmVyaXR5X2lvLCBpbml0aWFsaXplIGl0IGluCnZlcml0eV9tYXAoKSwgYW5kIHNl
dCBpdCBvbmx5IGFyb3VuZCB0aGUgc3luY2hyb25vdXMgaGFzaCB0cmVlIHdhbGsgaW4KZmVjX3Jl
YWRfYnVmcygpLiAgV2hpbGUgdGhlIGZsYWcgaXMgc2V0LCBhIHNwZWN1bGF0aXZlIHZlcmlmaWNh
dGlvbgpmYWlsdXJlIHJldHVybnMgLUVJTyB3aXRob3V0IGludm9raW5nIHRoZSBjb3JydXB0aW9u
IHBvbGljeSBvcgpyZWNvcmRpbmcgYSBtaXNtYXRjaC4gIFJlYWwgY29ycnVwdGlvbiBmb3VuZCBv
biB0aGUgbm9ybWFsIHZlcmlmaWNhdGlvbgpwYXRoIGlzIHN0aWxsIGhhbmRsZWQgYXMgYmVmb3Jl
LgoKU2lnbmVkLW9mZi1ieTogd2VpamlhbmcuemhvdSA8d2VpamlhbmcuemhvdUB1bmlzb2MuY29t
PgotLS0KIGRyaXZlcnMvbWQvZG0tdmVyaXR5LWZlYy5jICAgIHwgMzYgKysrKysrKysrKysrKysr
KysrKysrKy0tLS0tLS0tLS0tLS0KIGRyaXZlcnMvbWQvZG0tdmVyaXR5LXRhcmdldC5jIHwgMTEg
KysrKysrKysrKysKIGRyaXZlcnMvbWQvZG0tdmVyaXR5LmggICAgICAgIHwgIDcgKysrKysrKwog
MyBmaWxlcyBjaGFuZ2VkLCA0MSBpbnNlcnRpb25zKCspLCAxMyBkZWxldGlvbnMoLSkKCmRpZmYg
LS1naXQgYS9kcml2ZXJzL21kL2RtLXZlcml0eS1mZWMuYyBiL2RyaXZlcnMvbWQvZG0tdmVyaXR5
LWZlYy5jCmluZGV4IGFhNDhjNzc4MGE0OWYuLmY3ZTc1ZTI4Yjk4MTEgMTAwNjQ0Ci0tLSBhL2Ry
aXZlcnMvbWQvZG0tdmVyaXR5LWZlYy5jCisrKyBiL2RyaXZlcnMvbWQvZG0tdmVyaXR5LWZlYy5j
CkBAIC0xNzUsNyArMTc1LDcgQEAgc3RhdGljIGludCBmZWNfcmVhZF9idWZzKHN0cnVjdCBkbV92
ZXJpdHkgKnYsIHN0cnVjdCBkbV92ZXJpdHlfaW8gKmlvLAogCQkJIHVuc2lnbmVkIGludCBvdXRf
cG9zLCBpbnQgKm5lcmFzKQogewogCWJvb2wgaXNfemVybzsKLQlpbnQgaSwgajsKKwlpbnQgaSwg
aiwgcjsKIAlzdHJ1Y3QgZG1fYnVmZmVyICpidWY7CiAJc3RydWN0IGRtX2J1ZmlvX2NsaWVudCAq
YnVmaW87CiAJc3RydWN0IGRtX3Zlcml0eV9mZWNfaW8gKmZpbyA9IGlvLT5mZWNfaW87CkBAIC0y
MjcsMjAgKzIyNywzMCBAQCBzdGF0aWMgaW50IGZlY19yZWFkX2J1ZnMoc3RydWN0IGRtX3Zlcml0
eSAqdiwgc3RydWN0IGRtX3Zlcml0eV9pbyAqaW8sCiAJCX0KIAogCQkvKiBsb2NhdGUgZXJhc3Vy
ZXMgaWYgdGhlIGJsb2NrIGlzIG9uIHRoZSBkYXRhIGRldmljZSAqLwotCQlpZiAoYnVmaW8gPT0g
di0+ZmVjLT5kYXRhX2J1ZmlvICYmCi0JCSAgICB2ZXJpdHlfaGFzaF9mb3JfYmxvY2sodiwgaW8s
IGJsb2NrLCB3YW50X2RpZ2VzdCwKLQkJCQkJICAmaXNfemVybykgPT0gMCkgewotCQkJLyogc2tp
cCBrbm93biB6ZXJvIGJsb2NrcyBlbnRpcmVseSAqLwotCQkJaWYgKGlzX3plcm8pCi0JCQkJZ290
byBkb25lOwotCisJCWlmIChidWZpbyA9PSB2LT5mZWMtPmRhdGFfYnVmaW8pIHsKIAkJCS8qCi0J
CQkgKiBza2lwIGlmIHdlIGhhdmUgYWxyZWFkeSBmb3VuZCB0aGUgdGhlb3JldGljYWwKLQkJCSAq
IG1heGltdW0gbnVtYmVyIChpLmUuIGZlYy0+cm9vdHMpIG9mIGVyYXN1cmVzCisJCQkgKiBUaGlz
IGhhc2ggdHJlZSB3YWxrIGlzIHNwZWN1bGF0aXZlOiBhIGZhaWx1cmUgb25seQorCQkJICogbWVh
bnMgZXJhc3VyZSBpbmZvcm1hdGlvbiBpcyB1bmF2YWlsYWJsZS4gIFN1cHByZXNzCisJCQkgKiB0
aGUgY29ycnVwdGlvbiBwb2xpY3kgd2hpbGUgaXQgcnVucywgc28gdGhhdCBhbgorCQkJICogSS9P
IGVycm9yIGhlcmUgY2Fubm90IHJlc3RhcnQgb3IgcGFuaWMgdGhlIHN5c3RlbS4KIAkJCSAqLwot
CQkJaWYgKG5lcmFzICYmICpuZXJhcyA8PSB2LT5mZWMtPnJvb3RzICYmCi0JCQkgICAgZmVjX2lz
X2VyYXN1cmUodiwgaW8sIHdhbnRfZGlnZXN0LCBiYnVmKSkKLQkJCQlmaW8tPmVyYXN1cmVzWygq
bmVyYXMpKytdID0gaTsKKwkJCWlvLT5mZWNfZXJhc3VyZV9sb29rdXAgPSB0cnVlOworCQkJciA9
IHZlcml0eV9oYXNoX2Zvcl9ibG9jayh2LCBpbywgYmxvY2ssIHdhbnRfZGlnZXN0LAorCQkJCQkJ
ICAmaXNfemVybyk7CisJCQlpby0+ZmVjX2VyYXN1cmVfbG9va3VwID0gZmFsc2U7CisJCQlpZiAo
ciA9PSAwKSB7CisJCQkJLyogc2tpcCBrbm93biB6ZXJvIGJsb2NrcyBlbnRpcmVseSAqLworCQkJ
CWlmIChpc196ZXJvKQorCQkJCQlnb3RvIGRvbmU7CisKKwkJCQkvKgorCQkJCSAqIHNraXAgaWYg
d2UgaGF2ZSBhbHJlYWR5IGZvdW5kIHRoZSB0aGVvcmV0aWNhbAorCQkJCSAqIG1heGltdW0gbnVt
YmVyIChpLmUuIGZlYy0+cm9vdHMpIG9mIGVyYXN1cmVzCisJCQkJICovCisJCQkJaWYgKG5lcmFz
ICYmICpuZXJhcyA8PSB2LT5mZWMtPnJvb3RzICYmCisJCQkJICAgIGZlY19pc19lcmFzdXJlKHYs
IGlvLCB3YW50X2RpZ2VzdCwgYmJ1ZikpCisJCQkJCWZpby0+ZXJhc3VyZXNbKCpuZXJhcykrK10g
PSBpOworCQkJfQogCQl9CiAKIAkJLyoKZGlmZiAtLWdpdCBhL2RyaXZlcnMvbWQvZG0tdmVyaXR5
LXRhcmdldC5jIGIvZHJpdmVycy9tZC9kbS12ZXJpdHktdGFyZ2V0LmMKaW5kZXggMTJiMWY3NmE4
YzM4OS4uNTNlYWU5ZjQxOTA4NyAxMDA2NDQKLS0tIGEvZHJpdmVycy9tZC9kbS12ZXJpdHktdGFy
Z2V0LmMKKysrIGIvZHJpdmVycy9tZC9kbS12ZXJpdHktdGFyZ2V0LmMKQEAgLTM3OSw2ICszNzks
MTYgQEAgc3RhdGljIGludCB2ZXJpdHlfdmVyaWZ5X2xldmVsKHN0cnVjdCBkbV92ZXJpdHkgKnYs
IHN0cnVjdCBkbV92ZXJpdHlfaW8gKmlvLAogCQkJCWF1eC0+aGFzaF92ZXJpZmllZCA9IDE7CiAJ
CQl9CiAJCQlnb3RvIHJlbGVhc2Vfb2s7CisJCX0gZWxzZSBpZiAoaW8tPmZlY19lcmFzdXJlX2xv
b2t1cCkgeworCQkJLyoKKwkJCSAqIEZFQyBpcyB3YWxraW5nIHRoZSBoYXNoIHRyZWUgc3BlY3Vs
YXRpdmVseSB0bworCQkJICogbG9jYXRlIGVyYXN1cmVzLiAgQSBmYWlsdXJlIGhlcmUgb25seSBt
ZWFucworCQkJICogZXJhc3VyZSBpbmZvcm1hdGlvbiBpcyB1bmF2YWlsYWJsZTsgaXQgaXMgbm90
CisJCQkgKiBjb3JydXB0aW9uIG9mIHRoaXMgYmlvJ3MgZGF0YSwgc28gZG8gbm90IGNhbGwKKwkJ
CSAqIHZlcml0eV9oYW5kbGVfZXJyKCkgb3IgcmVjb3JkIGEgbWlzbWF0Y2guCisJCQkgKi8KKwkJ
CXIgPSAtRUlPOworCQkJZ290byByZWxlYXNlX3JldF9yOwogCQl9IGVsc2UgaWYgKHZlcml0eV9o
YW5kbGVfZXJyKHYsCiAJCQkJCSAgIERNX1ZFUklUWV9CTE9DS19UWVBFX01FVEFEQVRBLAogCQkJ
CQkgICBoYXNoX2Jsb2NrKSkgewpAQCAtODcxLDYgKzg4MSw3IEBAIHN0YXRpYyBpbnQgdmVyaXR5
X21hcChzdHJ1Y3QgZG1fdGFyZ2V0ICp0aSwgc3RydWN0IGJpbyAqYmlvKQogCWlvLT5ibG9jayA9
IGJpby0+YmlfaXRlci5iaV9zZWN0b3IgPj4gKHYtPmRhdGFfZGV2X2Jsb2NrX2JpdHMgLSBTRUNU
T1JfU0hJRlQpOwogCWlvLT5uX2Jsb2NrcyA9IGJpby0+YmlfaXRlci5iaV9zaXplID4+IHYtPmRh
dGFfZGV2X2Jsb2NrX2JpdHM7CiAJaW8tPmhhZF9taXNtYXRjaCA9IGZhbHNlOworCWlvLT5mZWNf
ZXJhc3VyZV9sb29rdXAgPSBmYWxzZTsKIAogCWJpby0+YmlfZW5kX2lvID0gdmVyaXR5X2VuZF9p
bzsKIAliaW8tPmJpX3ByaXZhdGUgPSBpbzsKZGlmZiAtLWdpdCBhL2RyaXZlcnMvbWQvZG0tdmVy
aXR5LmggYi9kcml2ZXJzL21kL2RtLXZlcml0eS5oCmluZGV4IDI5MjIyNjM1MDFmNjguLjkxNDM5
MjBkMmQ1NTEgMTAwNjQ0Ci0tLSBhL2RyaXZlcnMvbWQvZG0tdmVyaXR5LmgKKysrIGIvZHJpdmVy
cy9tZC9kbS12ZXJpdHkuaApAQCAtMTAzLDYgKzEwMywxMyBAQCBzdHJ1Y3QgZG1fdmVyaXR5X2lv
IHsKIAl1bnNpZ25lZCBpbnQgbl9ibG9ja3M7CiAJYm9vbCBpbl9iaDsKIAlib29sIGhhZF9taXNt
YXRjaDsKKwkvKgorCSAqIFNldCB3aGlsZSBGRUMgbG9va3MgdXAgZGF0YSBibG9jayBoYXNoZXMg
dG8gbG9jYXRlIGVyYXN1cmVzLgorCSAqIFZlcmlmaWNhdGlvbiBmYWlsdXJlcyBkdXJpbmcgc3Vj
aCBsb29rdXBzIG9ubHkgbWVhbiB0aGF0IGVyYXN1cmUKKwkgKiBpbmZvcm1hdGlvbiBpcyB1bmF2
YWlsYWJsZTsgdGhleSBtdXN0IG5vdCB0cmlnZ2VyIHRoZSBjb3JydXB0aW9uCisJICogcG9saWN5
LgorCSAqLworCWJvb2wgZmVjX2VyYXN1cmVfbG9va3VwOwogCiAjaWZkZWYgQ09ORklHX0RNX1ZF
UklUWV9GRUMKIAlzdHJ1Y3QgZG1fdmVyaXR5X2ZlY19pbyAqZmVjX2lvOwotLSAKMi4zNC4xCg==
