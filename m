Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=222.66.158.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796361568;
	b=FXEglVwX5QC/8YKZtqLV7FyO6Up7hOSyJzT/10XudQkeShhsR42t4brh/OsobAYEw58C
	 XrjrButA8YzLi7zD2kPgQP6UMZgTFOP6o11V3gr7NafHhu33kU4X47Coy3gR+0xpwS6Zb
	 Lz9PJV/k/nVzsSG7MKrpDd/fdG6ktfhpb5bK4FLpIBgp8fdrooDIQMyoJAZm7iT8Ce/G8
	 /wsmpRqTOeJUmWx+sjT1RjY/3xsXc4ORWq4+XN5YTVpz9V+jJ5eh7L4qBo/ChhOdQ71Is
	 FUCAxrDxiy9OAoh8Dtn0luRISkES+l0jrp7CD5SrCc+7+vMtOLASC5Cw6zzm00/xv/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796361568;
	h=DMARC-Filter:Received:Received:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-exchange-messagesentrepresentingtype:
	 x-ms-exchange-transport-fromentityheader:x-originating-ip:
	 Content-Type:Content-ID:Content-Transfer-Encoding:MIME-Version:X-MAIL:
	 DKIM-Signature;
	bh=YAvN1FGxNL1ZAMMLd05Rb95weR9S6h2i/IdC7Asalog=;
	b=l41yjLHNHx2whYj9i8O0QQ90/ewwbD9Jy2NVtXCTNpAZ4TwvePaR+DDCRQlurwsBE23A
	 oN+ldjqI5uaSPN/AF43f8eOSpZV0pFwDek66GDiA9WHratIVz5kpfFRTMci3nmScmG5ua
	 o0nGHolzf0zfsAlnzfGxmes2gI21B73DjvffT+KICpZXTsCgZeFbTNiofxo6a/vPXQua4
	 YF5D0B3H5TDmma/tdIxVZeeS/NNaGck2JVmxVRGLEdipB18K6oyulls7giidhMeEEaLfU
	 dASQHD3fG+UpggNwixa9LUek31uelQGXC4ehqYxtTmxtqJBlKSNawY9ONhIFmjxRg3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=unisoc.com;
	spf=pass smtp.mailfrom=unisoc.com;
	dkim=pass header.d=unisoc.com header.i=@unisoc.com header.a=rsa-sha256 header.s=default header.b=wUKPnDgO;
	arc=none smtp.remote-ip=222.66.158.135
Received: from SHSQR01.spreadtrum.com (mx1.unisoc.com [222.66.158.135])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14BA0606A32C
	for <dm-devel@lists.linux.dev>; Fri,  4 Dec 2026 05:19:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14BA0606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=unisoc.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=unisoc.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=unisoc.com header.i=@unisoc.com header.a=rsa-sha256 header.s=default header.b=wUKPnDgO
Received: from dlp.unisoc.com ([10.29.3.83])
	by SHSQR01.spreadtrum.com with ESMTPS id 6B45JCiB081115
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NO);
	Fri, 4 Dec 2026 13:19:12 +0800 (+08)
	(envelope-from weijiang.zhou@unisoc.com)
Received: from SHDLP.spreadtrum.com (shmbx06.spreadtrum.com [10.0.1.11])
	by dlp.unisoc.com (SkyGuard) with ESMTPS id 4jgftC2LW8z1VVX;
	Fri,  4 Dec 2026 13:18:59 +0800 (CST)
Received: from zeshmbx08.spreadtrum.com (10.29.3.106) by
 shmbx06.spreadtrum.com (10.0.1.11) with Microsoft SMTP Server (TLS) id
 15.0.1497.48; Fri, 4 Dec 2026 13:19:12 +0800
Received: from zeshmbx08.spreadtrum.com ([fe80::e01e:2441:3a50:dadb]) by
 zeshmbx08.spreadtrum.com ([fe80::e01e:2441:3a50:dadb%17]) with mapi id
 15.00.1497.048; Fri, 4 Dec 2026 13:19:12 +0800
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
Subject: [RFC PATCH v3 3/3] dm-verity: avoid corruption policy during FEC
 erasure lookup
Thread-Topic: [RFC PATCH v3 3/3] dm-verity: avoid corruption policy during FEC
 erasure lookup
Thread-Index: AQHdg67/4pK5veZ5sESKbzyae355Qg==
Date: Fri, 4 Dec 2026 05:19:12 +0000
Message-ID: <e77df1008ddfc7f17d8b1e40cf5c44e1@zeshmbx08.spreadtrum.com>
References: <5188c1e8-c08a-2a56-7e4c-1d84aba4df35@redhat.com>
	<179436615557.34024.8414792860115638345@unisoc.com>
	<c610cc13-cffb-45eb-6750-40a814d60efd@redhat.com>
	<CABCJKucwN7yMAp_cgcyJaFJ=XjKPz-rZ5wc=nKe53Dk2dURVQg@mail.gmail.com>
	<20261113053639.GA76778@sol>
	<6b4ac19a42ce4297ae89ae0ae2fea674@zeshmbx08.spreadtrum.com>
	<f43b60591b5d49a4b815c5442233f105@zeshmbx08.spreadtrum.com>
	<20261202190429.GC338490@google.com>
	<35bcc428f6c0956f414a394d333e8e63@zeshmbx08.spreadtrum.com>
	<6e1ac631ecc44f41a38e8734cfffaca6@zeshmbx08.spreadtrum.com>
	<20261203184146.GC2267@sol>
	<f55322e3a71277d927476ddb372064e0@zeshmbx08.spreadtrum.com>
In-Reply-To: <f55322e3a71277d927476ddb372064e0@zeshmbx08.spreadtrum.com>
Accept-Language: zh-CN, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-exchange-messagesentrepresentingtype: 1
x-ms-exchange-transport-fromentityheader: Hosted
Content-Type: text/plain; charset="utf-8"
Content-ID: <E2F82E75CB193640A3FD4469097B1D43@unisoc.com>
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
X-MAIL:SHSQR01.spreadtrum.com 6B45JCiB081115
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=unisoc.com;
	s=default; t=1796361565;
	bh=YAvN1FGxNL1ZAMMLd05Rb95weR9S6h2i/IdC7Asalog=;
	h=From:To:CC:Subject:Date:References:In-Reply-To;
	b=wUKPnDgOtz6ymsFEhJfeNKhAULbIgrGjrIsna+cGXh523fVxKm0H6n1amSp59SaKa
	 hXBgmzu69zt4x+3rrH99ttC1W//YO7VFQx5Olm4UYNrK9+CqOXo9/tLqociKdBA8C1
	 Qmyee2Qx94HgkQHmWmLni+7GUj2Jf0y8rPWMhIudWDmT+TQrEolp9pYWewOH1aqlGG
	 9NLJ465sFVlvUpspGfx12Z9BdEZ/15anVbw3yh8gAIPG6rg/GzFZBI112b8sGKxK4E
	 GC5MOQlryhp17NWDGmObMknFgVQzi6xfGh7pTt39gj14G3fcZWRqQv+o3ZG9q9tKpH
	 p2CagBSUwbeHQ==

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
LWZlYy5jCmluZGV4IDM5NmZlNWUzZGI4NS4uYmFiMmZkYzhiNmYzIDEwMDY0NAotLS0gYS9kcml2
ZXJzL21kL2RtLXZlcml0eS1mZWMuYworKysgYi9kcml2ZXJzL21kL2RtLXZlcml0eS1mZWMuYwpA
QCAtMTc1LDcgKzE3NSw3IEBAIHN0YXRpYyBpbnQgZmVjX3JlYWRfYnVmcyhzdHJ1Y3QgZG1fdmVy
aXR5ICp2LCBzdHJ1Y3QgZG1fdmVyaXR5X2lvICppbywKIAkJCSB1bnNpZ25lZCBpbnQgb3V0X3Bv
cywgaW50ICpuZXJhcykKIHsKIAlib29sIGlzX3plcm87Ci0JaW50IGksIGo7CisJaW50IGksIGos
IHI7CiAJc3RydWN0IGRtX2J1ZmZlciAqYnVmOwogCXN0cnVjdCBkbV9idWZpb19jbGllbnQgKmJ1
ZmlvOwogCXN0cnVjdCBkbV92ZXJpdHlfZmVjX2lvICpmaW8gPSBpby0+ZmVjX2lvOwpAQCAtMjI3
LDIwICsyMjcsMzAgQEAgc3RhdGljIGludCBmZWNfcmVhZF9idWZzKHN0cnVjdCBkbV92ZXJpdHkg
KnYsIHN0cnVjdCBkbV92ZXJpdHlfaW8gKmlvLAogCQl9CiAKIAkJLyogbG9jYXRlIGVyYXN1cmVz
IGlmIHRoZSBibG9jayBpcyBvbiB0aGUgZGF0YSBkZXZpY2UgKi8KLQkJaWYgKGJ1ZmlvID09IHYt
PmZlYy0+ZGF0YV9idWZpbyAmJgotCQkgICAgdmVyaXR5X2hhc2hfZm9yX2Jsb2NrKHYsIGlvLCBi
bG9jaywgd2FudF9kaWdlc3QsCi0JCQkJCSAgJmlzX3plcm8pID09IDApIHsKLQkJCS8qIHNraXAg
a25vd24gemVybyBibG9ja3MgZW50aXJlbHkgKi8KLQkJCWlmIChpc196ZXJvKQotCQkJCWdvdG8g
ZG9uZTsKLQorCQlpZiAoYnVmaW8gPT0gdi0+ZmVjLT5kYXRhX2J1ZmlvKSB7CiAJCQkvKgotCQkJ
ICogc2tpcCBpZiB3ZSBoYXZlIGFscmVhZHkgZm91bmQgdGhlIHRoZW9yZXRpY2FsCi0JCQkgKiBt
YXhpbXVtIG51bWJlciAoaS5lLiBmZWMtPnJvb3RzKSBvZiBlcmFzdXJlcworCQkJICogVGhpcyBo
YXNoIHRyZWUgd2FsayBpcyBzcGVjdWxhdGl2ZTogYSBmYWlsdXJlIG9ubHkKKwkJCSAqIG1lYW5z
IGVyYXN1cmUgaW5mb3JtYXRpb24gaXMgdW5hdmFpbGFibGUuICBTdXBwcmVzcworCQkJICogdGhl
IGNvcnJ1cHRpb24gcG9saWN5IHdoaWxlIGl0IHJ1bnMsIHNvIHRoYXQgYW4KKwkJCSAqIEkvTyBl
cnJvciBoZXJlIGNhbm5vdCByZXN0YXJ0IG9yIHBhbmljIHRoZSBzeXN0ZW0uCiAJCQkgKi8KLQkJ
CWlmIChuZXJhcyAmJiAqbmVyYXMgPCB2LT5mZWMtPnJvb3RzICYmCi0JCQkgICAgZmVjX2lzX2Vy
YXN1cmUodiwgaW8sIHdhbnRfZGlnZXN0LCBiYnVmKSkKLQkJCQlmaW8tPmVyYXN1cmVzWygqbmVy
YXMpKytdID0gaTsKKwkJCWlvLT5mZWNfZXJhc3VyZV9sb29rdXAgPSB0cnVlOworCQkJciA9IHZl
cml0eV9oYXNoX2Zvcl9ibG9jayh2LCBpbywgYmxvY2ssIHdhbnRfZGlnZXN0LAorCQkJCQkJICAm
aXNfemVybyk7CisJCQlpby0+ZmVjX2VyYXN1cmVfbG9va3VwID0gZmFsc2U7CisJCQlpZiAociA9
PSAwKSB7CisJCQkJLyogc2tpcCBrbm93biB6ZXJvIGJsb2NrcyBlbnRpcmVseSAqLworCQkJCWlm
IChpc196ZXJvKQorCQkJCQlnb3RvIGRvbmU7CisKKwkJCQkvKgorCQkJCSAqIHNraXAgaWYgd2Ug
aGF2ZSBhbHJlYWR5IGZvdW5kIHRoZSB0aGVvcmV0aWNhbAorCQkJCSAqIG1heGltdW0gbnVtYmVy
IChpLmUuIGZlYy0+cm9vdHMpIG9mIGVyYXN1cmVzCisJCQkJICovCisJCQkJaWYgKG5lcmFzICYm
ICpuZXJhcyA8IHYtPmZlYy0+cm9vdHMgJiYKKwkJCQkgICAgZmVjX2lzX2VyYXN1cmUodiwgaW8s
IHdhbnRfZGlnZXN0LCBiYnVmKSkKKwkJCQkJZmlvLT5lcmFzdXJlc1soKm5lcmFzKSsrXSA9IGk7
CisJCQl9CiAJCX0KIAogCQkvKgpkaWZmIC0tZ2l0IGEvZHJpdmVycy9tZC9kbS12ZXJpdHktdGFy
Z2V0LmMgYi9kcml2ZXJzL21kL2RtLXZlcml0eS10YXJnZXQuYwppbmRleCAxMmI1ZmYxYjk5Y2Eu
LjIwMzZmYjA4ODExZSAxMDA2NDQKLS0tIGEvZHJpdmVycy9tZC9kbS12ZXJpdHktdGFyZ2V0LmMK
KysrIGIvZHJpdmVycy9tZC9kbS12ZXJpdHktdGFyZ2V0LmMKQEAgLTM4NSw2ICszODUsMTYgQEAg
c3RhdGljIGludCB2ZXJpdHlfdmVyaWZ5X2xldmVsKHN0cnVjdCBkbV92ZXJpdHkgKnYsIHN0cnVj
dCBkbV92ZXJpdHlfaW8gKmlvLAogCQkJCWF1eC0+aGFzaF92ZXJpZmllZCA9IDE7CiAJCQl9CiAJ
CQlnb3RvIHJlbGVhc2Vfb2s7CisJCX0gZWxzZSBpZiAoaW8tPmZlY19lcmFzdXJlX2xvb2t1cCkg
eworCQkJLyoKKwkJCSAqIEZFQyBpcyB3YWxraW5nIHRoZSBoYXNoIHRyZWUgc3BlY3VsYXRpdmVs
eSB0bworCQkJICogbG9jYXRlIGVyYXN1cmVzLiAgQSBmYWlsdXJlIGhlcmUgb25seSBtZWFucwor
CQkJICogZXJhc3VyZSBpbmZvcm1hdGlvbiBpcyB1bmF2YWlsYWJsZTsgaXQgaXMgbm90CisJCQkg
KiBjb3JydXB0aW9uIG9mIHRoaXMgYmlvJ3MgZGF0YSwgc28gZG8gbm90IGNhbGwKKwkJCSAqIHZl
cml0eV9oYW5kbGVfZXJyKCkgb3IgcmVjb3JkIGEgbWlzbWF0Y2guCisJCQkgKi8KKwkJCXIgPSAt
RUlPOworCQkJZ290byByZWxlYXNlX3JldF9yOwogCQl9IGVsc2UgaWYgKHZlcml0eV9oYW5kbGVf
ZXJyKHYsCiAJCQkJCSAgIERNX1ZFUklUWV9CTE9DS19UWVBFX01FVEFEQVRBLAogCQkJCQkgICBo
YXNoX2Jsb2NrKSkgewpAQCAtODY3LDYgKzg3Nyw3IEBAIHN0YXRpYyBpbnQgdmVyaXR5X21hcChz
dHJ1Y3QgZG1fdGFyZ2V0ICp0aSwgc3RydWN0IGJpbyAqYmlvKQogCWlvLT5ibG9jayA9IGJpby0+
YmlfaXRlci5iaV9zZWN0b3IgPj4gKHYtPmRhdGFfZGV2X2Jsb2NrX2JpdHMgLSBTRUNUT1JfU0hJ
RlQpOwogCWlvLT5uX2Jsb2NrcyA9IGJpby0+YmlfaXRlci5iaV9zaXplID4+IHYtPmRhdGFfZGV2
X2Jsb2NrX2JpdHM7CiAJaW8tPmhhZF9taXNtYXRjaCA9IGZhbHNlOworCWlvLT5mZWNfZXJhc3Vy
ZV9sb29rdXAgPSBmYWxzZTsKIAogCWJpby0+YmlfZW5kX2lvID0gdmVyaXR5X2VuZF9pbzsKIAli
aW8tPmJpX3ByaXZhdGUgPSBpbzsKZGlmZiAtLWdpdCBhL2RyaXZlcnMvbWQvZG0tdmVyaXR5Lmgg
Yi9kcml2ZXJzL21kL2RtLXZlcml0eS5oCmluZGV4IDY1MTlhMjc3OWUxNi4uZTY4MmUyM2UwMDM1
IDEwMDY0NAotLS0gYS9kcml2ZXJzL21kL2RtLXZlcml0eS5oCisrKyBiL2RyaXZlcnMvbWQvZG0t
dmVyaXR5LmgKQEAgLTEwMiw2ICsxMDIsMTMgQEAgc3RydWN0IGRtX3Zlcml0eV9pbyB7CiAJdW5z
aWduZWQgaW50IG5fYmxvY2tzOwogCWJvb2wgaW5fYmg7CiAJYm9vbCBoYWRfbWlzbWF0Y2g7CisJ
LyoKKwkgKiBTZXQgd2hpbGUgRkVDIGxvb2tzIHVwIGRhdGEgYmxvY2sgaGFzaGVzIHRvIGxvY2F0
ZSBlcmFzdXJlcy4KKwkgKiBWZXJpZmljYXRpb24gZmFpbHVyZXMgZHVyaW5nIHN1Y2ggbG9va3Vw
cyBvbmx5IG1lYW4gdGhhdCBlcmFzdXJlCisJICogaW5mb3JtYXRpb24gaXMgdW5hdmFpbGFibGU7
IHRoZXkgbXVzdCBub3QgdHJpZ2dlciB0aGUgY29ycnVwdGlvbgorCSAqIHBvbGljeS4KKwkgKi8K
Kwlib29sIGZlY19lcmFzdXJlX2xvb2t1cDsKIAogI2lmZGVmIENPTkZJR19ETV9WRVJJVFlfRkVD
CiAJc3RydWN0IGRtX3Zlcml0eV9mZWNfaW8gKmZlY19pbzsKLS0gCjIuNDMuMC53aW5kb3dzLjEK
