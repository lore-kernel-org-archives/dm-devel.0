Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=222.66.158.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796216742;
	b=P9WeZ69wiRLOp8U8Pnqn076M9BMIAkc7yOpYSDSC30ju90vKXNcTivcTX0nWgPLtrbPu
	 JcnV8xxIJi2BbHr/WuOOpZqAOaC3zx7q7m7XZjR9tA5ME+w8oAlDyE+H9PqyY139KWhIe
	 7npY08b6APrUWPaMIlThxNMerSSvlFQUIjxv27rHlQxBz4kXoAGUYemcBaAKnST34F4Qu
	 ELHtaYkXpDLCtW9iHyURlNxIm2pdW/ZA5GnHNAXxm6Q3r74Ew569y4OnHrOdaO5z2bbft
	 swU6n6tjREXKvNsWwVGdCsqQOkbLHSdWucKZHvw8GakhCoqOIIYkyyMFkehmZuE3V3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796216742;
	h=DMARC-Filter:Received:Received:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-exchange-messagesentrepresentingtype:
	 x-ms-exchange-transport-fromentityheader:x-originating-ip:
	 Content-Type:Content-ID:Content-Transfer-Encoding:MIME-Version:X-MAIL:
	 DKIM-Signature;
	bh=j2E7FBFboLeZnzGuyTNGHeVpn8vaxMr0Uek+Seri3x4=;
	b=Pd9JNJc8fkJLn/tHL4KBvnbofEjnMElYhAzTRStrXDbG9QsQU4ZZeyQJ0kCrVJ4Owuog
	 nU3NhyEY6/MsPnAc8GVCrgYrYJjyeAeTR1TdKb3YZ8OnpBe2TSR7INF8jHoX1f9ZG1rFv
	 UT1Hh1L5apmd3b3qNX4lhnukHqIoXF8lf3YRE/qRayOg/60RrLmXRkptc9WxMm+b0EnJk
	 yvH69jXuQo8odFn2tepc855L0PUqW3dFFeZ09CL/zWBSqjW2lJvcxyOPNHOBWl+KJIhlb
	 lMU2hHAF+PmMah79mf+7uWRN9+KHyQq5MpX4U4qF23Ey9Gya8u5S7WlcIx8qZMpH9ng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=unisoc.com;
	spf=pass smtp.mailfrom=unisoc.com;
	dkim=pass header.d=unisoc.com header.i=@unisoc.com header.a=rsa-sha256 header.s=default header.b=XbXNSLPE;
	arc=none smtp.remote-ip=222.66.158.135
Received: from SHSQR01.spreadtrum.com (mx1.unisoc.com [222.66.158.135])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDDCD606A333
	for <dm-devel@lists.linux.dev>; Wed,  2 Dec 2026 13:05:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EDDCD606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=unisoc.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=unisoc.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=unisoc.com header.i=@unisoc.com header.a=rsa-sha256 header.s=default header.b=XbXNSLPE
Received: from dlp.unisoc.com ([10.29.3.83])
	by SHSQR01.spreadtrum.com with ESMTPS id 6B2D5J6F072080
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NO);
	Wed, 2 Dec 2026 21:05:19 +0800 (+08)
	(envelope-from weijiang.zhou@unisoc.com)
Received: from SHDLP.spreadtrum.com (zeshmbx08.spreadtrum.com [10.29.3.106])
	by dlp.unisoc.com (SkyGuard) with ESMTPS id 4jfdK21WhNz1VVX;
	Wed,  2 Dec 2026 21:05:10 +0800 (CST)
Received: from zeshmbx08.spreadtrum.com (10.29.3.106) by
 zeshmbx08.spreadtrum.com (10.29.3.106) with Microsoft SMTP Server (TLS) id
 15.0.1497.48; Wed, 2 Dec 2026 21:05:19 +0800
Received: from zeshmbx08.spreadtrum.com ([fe80::e01e:2441:3a50:dadb]) by
 zeshmbx08.spreadtrum.com ([fe80::e01e:2441:3a50:dadb%17]) with mapi id
 15.00.1497.048; Wed, 2 Dec 2026 21:05:19 +0800
From: =?utf-8?B?5ZGo5Lyf5rGfIChXZWlqaWFuZyBaaG91KQ==?=
	<weijiang.zhou@unisoc.com>
To: Eric Biggers <ebiggers@kernel.org>,
        Sami Tolvanen
	<samitolvanen@google.com>,
        Mikulas Patocka <mpatocka@redhat.com>
CC: "dm-devel@lists.linux.dev" <dm-devel@lists.linux.dev>,
        Alasdair Kergon
	<agk@redhat.com>, Mike Snitzer <snitzer@kernel.org>,
        Benjamin Marzinski
	<bmarzins@redhat.com>,
        =?utf-8?B?6YeR57qi5a6HIChIb25neXUgSmluKQ==?=
	<hongyu.jin@unisoc.com>,
        =?utf-8?B?5ZC056Wl56aEIChYaWFuZ2x1IFd1KQ==?=
	<Xianglu.Wu@unisoc.com>,
        =?utf-8?B?5ZC05ZGo6ZWcIChKdXN0aW4gV3Up?=
	<Justin.Wu@unisoc.com>
Subject: Re: [RFC PATCH 1/2] dm-verity: don't decode FEC into a dm_bufio page
 that is already in the cache
Thread-Topic: [RFC PATCH 1/2] dm-verity: don't decode FEC into a dm_bufio page
 that is already in the cache
Thread-Index: Ad14J1E/zRvefI0MTB+NRbwqGCY14QKNncJ5
Date: Wed, 2 Dec 2026 13:05:19 +0000
Message-ID: <f43b60591b5d49a4b815c5442233f105@zeshmbx08.spreadtrum.com>
References: <27b2dc50d3bb497ea3f3f84e7e4b271c@zeshmbx08.spreadtrum.com>
 <5188c1e8-c08a-2a56-7e4c-1d84aba4df35@redhat.com>
 <179436615557.34024.8414792860115638345@unisoc.com>
 <c610cc13-cffb-45eb-6750-40a814d60efd@redhat.com>
 <CABCJKucwN7yMAp_cgcyJaFJ=XjKPz-rZ5wc=nKe53Dk2dURVQg@mail.gmail.com>
 <20261113053639.GA76778@sol>
 <6b4ac19a42ce4297ae89ae0ae2fea674@zeshmbx08.spreadtrum.com>
In-Reply-To: <6b4ac19a42ce4297ae89ae0ae2fea674@zeshmbx08.spreadtrum.com>
Accept-Language: zh-CN, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-exchange-messagesentrepresentingtype: 1
x-ms-exchange-transport-fromentityheader: Hosted
Content-Type: text/plain; charset="utf-8"
Content-ID: <9B9395733CBFA04088A3B42C67DFC6B9@unisoc.com>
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
X-MAIL:SHSQR01.spreadtrum.com 6B2D5J6F072080
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=unisoc.com;
	s=default; t=1796216728;
	bh=j2E7FBFboLeZnzGuyTNGHeVpn8vaxMr0Uek+Seri3x4=;
	h=From:To:CC:Subject:Date:References:In-Reply-To;
	b=XbXNSLPEppmCVWh84PCV23fSaLy3oC3WY/B4y+tia+aEMGv+m5/Ok3vWzt8uxzmIv
	 A5Pg2/ynRE6fiwNgbGAP9Lhfj5YPK1kVfksqC8zj34pgTlFF//UnYzZIXLd1ikm19+
	 NY4TAA+onAYGV/Mm1Ki6/dXu9YpsgLApKmSGkcTvGyG2yZfQnnnjnpziAs68+wvbAr
	 n84UAFPK+/QOBa9GgChJYec8yj7+3t6pdaVJzLAuoVI5YDivTUjQSrv40dC0/ZBBSJ
	 L9Kn7cmvaLPwqamgGCm/C2yufsvGhkPtBcsbeOTbWg8F9Qiqame1hqFmzq8KJVYrHB
	 vFKfWdvPPaZfw==

SGkgRXJpYywgU2FtaSBhbmQgTWlrdWxhcywNCg0KU29ycnkgdG8gcGluZyB0aGlzIHRocmVhZCBh
Z2FpbiAtIHdlIGtub3cgdGhpcyBpcyBhIGJ1c3kgdGltZSBvZg0KeWVhciwgYW5kIHdlIGFyZSBn
cmF0ZWZ1bCBmb3IgdGhlIGhlbHAgeW91IGhhdmUgYWxyZWFkeSBnaXZlbiB1cy4NCg0KV2UgYXJl
IGdlbnRseSBmb2xsb3dpbmcgdXAgb24gdGhlIGZvdXItcGF0Y2ggc2VyaWVzIHdlIHNlbnQgb24g
Tm92IDE5DQooYXMgYXR0YWNobWVudHMgaW4gdGhpcyB0aHJlYWQpLCB3aGljaCBpbXBsZW1lbnRz
IHRoZSBhcHByb2FjaCB5b3UNCnJlY29tbWVuZGVkOiBGRUMgZGVjb2RlcyBpbnRvIHRoZSBwZXIt
SS9PIGZpby0+b3V0cHV0IGJ1ZmZlciBmaXJzdA0KYW5kIHBvcHVsYXRlcyB0aGUgY2FjaGUgYXRv
bWljYWxseSB0aHJvdWdoIGEgbmV3IGRtLWJ1ZmlvIGludGVyZmFjZQ0KKDAwMDIvMDAwMyksIGFu
ZCB0aGUgY29ycnVwdGlvbiBwb2xpY3kgaXMgbm8gbG9uZ2VyIGludm9rZWQgd2hpbGUgdGhlDQpl
cmFzdXJlIGxvb2t1cCB3YWxrcyB0aGUgaGFzaCB0cmVlICgwMDA0KS4NCg0KRmlyc3QsIGNvdWxk
IHlvdSBsZXQgdXMga25vdyB3aGV0aGVyIHRoYXQgZW1haWwgYW5kIGl0cyBhdHRhY2htZW50cw0K
cmVhY2hlZCB5b3U/ICBPdXIgY29ycG9yYXRlIG1haWwgZ2F0ZXdheSBoYXMgbWFuZ2xlZCBvdXIg
b3V0Ym91bmQgbWFpbA0KYmVmb3JlICh0aGUgbG9zdCBUQUJzIGFuZCB0aGUgYXBwZW5kZWQgZm9v
dGVycyB5b3Ugc2F3KSwgc28gaWYgdGhlDQptZXNzYWdlIG9yIHRoZSBwYXRjaGVzIGFycml2ZWQg
ZGFtYWdlZCBvciB3ZXJlIGZpbHRlcmVkIG91dCwgd2Ugd2lsbA0KZ2xhZGx5IHJlc2VuZCB0aGVt
IGlubGluZS4NCg0KU2Vjb25kLCB3aGVuZXZlciB5b3UgY2FuIGZpbmQgYSBtb21lbnQsIHdlIHdv
dWxkIGFwcHJlY2lhdGUgeW91cg0KY29tbWVudHMgb24gcGF0Y2hlcyAwMDAyLTAwMDQuICBXZSBh
cmUgbm90IGNvbW1pdHRlZCB0byBvdXIgb3duDQp2ZXJzaW9uOiBpZiB5b3Ugc2VlIGEgYmV0dGVy
IGFwcHJvYWNoLCBvciBpZiB5b3Ugd291bGQgcmF0aGVyIHRha2UgdGhlDQpzZXJpZXMgb3Zlciwg
cmV3b3JrIGl0LCBvciByZXBsYWNlIGl0IHdpdGggc29tZXRoaW5nIG9mIHlvdXIgb3duLCB3ZQ0K
d291bGQgbXVjaCBwcmVmZXIgdGhlIGZpeCB0byBjb21lIGZyb20geW91LiAgT24gb3VyIHNpZGUg
dGhlIHN0cmVzcw0KdGVzdGluZyBvZiB0aGUgc2VyaWVzIGlzIHN0aWxsIGluIHByb2dyZXNzOyB3
ZSB3aWxsIHNoYXJlIHRoZSByZXN1bHRzDQphcyBzb29uIGFzIGl0IGNvbXBsZXRlcy4NCg0KRmlu
YWxseSwgdHdvIHF1ZXN0aW9ucyBhYm91dCB0aGUgQW5kcm9pZCBHS0kgc2lkZToNCg0KMS4gRXJp
YywgeW91IG1lbnRpb25lZCB0aGF0IHRoZSBzaHV0ZG93biB3b3JrYXJvdW5kICh1cHN0cmVhbSBj
b21taXQNCiAgIDQ3OTMwZDEyMzZkMiwgbm93IGFsc28gcXVldWVkIGZvciB0aGUgNi4xMi82LjE4
LzcuMyBzdGFibGUgdHJlZXMpDQogICBoYWQgYmVlbiBjaGVycnktcGlja2VkIHRvIHRoZSBBbmRy
b2lkIENvbW1vbiBLZXJuZWwgYnJhbmNoZXMuDQogICBXaWxsIGl0IGJlIHBhcnQgb2YgdGhlIERl
Y2VtYmVyIHF1YXJ0ZXJseSByZWxlYXNlIChRUFIpPyAgSWYgbm90LA0KICAgd2hlbiBpcyB0aGUg
bmV4dCBHS0kgYnVpbGQgdGhhdCBjb250YWlucyBpdCBleHBlY3RlZD8gIE91ciBBbmRyb2lkDQog
ICAxNyBwcm9qZWN0cyBwYWNlIHRoZWlyIE9UQSBwbGFucyBhZ2FpbnN0IHRoZSBHS0kgY2FkZW5j
ZSwgc28gZXZlbg0KICAgYSByb3VnaCBlc3RpbWF0ZSB3b3VsZCBoZWxwIHVzIGEgbG90Lg0KDQoy
LiBBYm91dCB0aGUgRkVDIHJvb3QtY2F1c2UgZml4IChvdXIgMDAwMi0wMDA0LCBvciB5b3VyIG93
biB2ZXJzaW9uDQogICBvZiBpdCk6IG91ciBkZXZpY2VzIGJvb3QgR29vZ2xlJ3MgR0tJIGltYWdl
cywgc28gd2UgY2Fubm90IGNhcnJ5DQogICB0aGUgc2VyaWVzIGluIG91ciBvd24ga2VybmVsIC0g
Zm9yIG5vdyBpdCBvbmx5IHJ1bnMgb24gYW4gaW50ZXJuYWwNCiAgIHRlc3QgYnJhbmNoIGZvciBz
dHJlc3MgdGVzdGluZywgYW5kIHRoZSBmaXggaGFzIHRvIHJlYWNoIG91cg0KICAgZGV2aWNlcyB0
aHJvdWdoIHRoZSBBQ0svR0tJLiAgT24gdGhlIGdlb21ldHJpZXMgd2UgZGVzY3JpYmVkLCBhDQog
ICBzaW5nbGUgZmFpbGVkIGhhc2ggcmVhZCByZXBvcnRzIGNvcnJ1cHRpb24gZXZlbiBvdXRzaWRl
IHNodXRkb3duLA0KICAgc28gdGhlIHRpbWluZyBtYXR0ZXJzIHRvIHVzLiAgSXMgdGhlcmUgYW55
IGNoYW5jZSB0aGUgZml4IGNvdWxkDQogICBzdGlsbCBtYWtlIGl0IGludG8gdGhlIERlY2VtYmVy
IFFQUiwgb3Igd291bGQgaXQgYmUgYSBsYXRlciBvbmU/DQogICBBbmQgaXMgdGhlcmUgYW55dGhp
bmcgd2UgY2FuIGRvIGZyb20gb3VyIHNpZGUgdG8gaGVscCBpdCBhbG9uZz8NCg0KQXMgYWx3YXlz
LCB3ZSBoYXZlIGRldmljZXMgdGhhdCByZXByb2R1Y2UgdGhlIGlzc3VlIGFuZCBhcmUgZ2xhZCB0
bw0KdmVyaWZ5IGFueSBhcHByb2FjaCB5b3UgcHJlZmVyLg0KDQpUaGFuayB5b3UgYWdhaW4gZm9y
IHlvdXIgdGltZSBhbmQgZ3VpZGFuY2UuDQoNCkJlc3QgcmVnYXJkcywNCldlaWppYW5nIFpob3UN
Cl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fDQogVGhpcyBlbWFpbCAoaW5jbHVkaW5n
IGl0cyBhdHRhY2htZW50cykgaXMgaW50ZW5kZWQgb25seSBmb3IgdGhlIHBlcnNvbiBvciBlbnRp
dHkgdG8gd2hpY2ggaXQgaXMgYWRkcmVzc2VkIGFuZCBtYXkgY29udGFpbiBpbmZvcm1hdGlvbiB0
aGF0IGlzIHByaXZpbGVnZWQsIGNvbmZpZGVudGlhbCBvciBvdGhlcndpc2UgcHJvdGVjdGVkIGZy
b20gZGlzY2xvc3VyZS4gVW5hdXRob3JpemVkIHVzZSwgZGlzc2VtaW5hdGlvbiwgZGlzdHJpYnV0
aW9uIG9yIGNvcHlpbmcgb2YgdGhpcyBlbWFpbCBvciB0aGUgaW5mb3JtYXRpb24gaGVyZWluIG9y
IHRha2luZyBhbnkgYWN0aW9uIGluIHJlbGlhbmNlIG9uIHRoZSBjb250ZW50cyBvZiB0aGlzIGVt
YWlsIG9yIHRoZSBpbmZvcm1hdGlvbiBoZXJlaW4sIGJ5IGFueW9uZSBvdGhlciB0aGFuIHRoZSBp
bnRlbmRlZCByZWNpcGllbnQsIG9yIGFuIGVtcGxveWVlIG9yIGFnZW50IHJlc3BvbnNpYmxlIGZv
ciBkZWxpdmVyaW5nIHRoZSBtZXNzYWdlIHRvIHRoZSBpbnRlbmRlZCByZWNpcGllbnQsIGlzIHN0
cmljdGx5IHByb2hpYml0ZWQuIElmIHlvdSBhcmUgbm90IHRoZSBpbnRlbmRlZCByZWNpcGllbnQs
IHBsZWFzZSBkbyBub3QgcmVhZCwgY29weSwgdXNlIG9yIGRpc2Nsb3NlIGFueSBwYXJ0IG9mIHRo
aXMgZS1tYWlsIHRvIG90aGVycy4gUGxlYXNlIG5vdGlmeSB0aGUgc2VuZGVyIGltbWVkaWF0ZWx5
IGFuZCBwZXJtYW5lbnRseSBkZWxldGUgdGhpcyBlLW1haWwgYW5kIGFueSBhdHRhY2htZW50cyBp
ZiB5b3UgcmVjZWl2ZWQgaXQgaW4gZXJyb3IuIEludGVybmV0IGNvbW11bmljYXRpb25zIGNhbm5v
dCBiZSBndWFyYW50ZWVkIHRvIGJlIHRpbWVseSwgc2VjdXJlLCBlcnJvci1mcmVlIG9yIHZpcnVz
LWZyZWUuIFRoZSBzZW5kZXIgZG9lcyBub3QgYWNjZXB0IGxpYWJpbGl0eSBmb3IgYW55IGVycm9y
cyBvciBvbWlzc2lvbnMuDQrmnKzpgq7ku7blj4rlhbbpmYTku7blhbfmnInkv53lr4bmgKfotKjv
vIzlj5fms5Xlvovkv53miqTkuI3lvpfms4TpnLLvvIzku4Xlj5HpgIHnu5nmnKzpgq7ku7bmiYDm
jIfnibnlrprmlLbku7bkurrjgILkuKXnpoHpnZ7nu4/mjojmnYPkvb/nlKjjgIHlrqPkvKDjgIHl
j5HluIPmiJblpI3liLbmnKzpgq7ku7bmiJblhbblhoXlrrnjgILoi6XpnZ7or6XnibnlrprmlLbk
u7bkurrvvIzor7fli7/pmIXor7vjgIHlpI3liLbjgIEg5L2/55So5oiW5oqr6Zyy5pys6YKu5Lu2
55qE5Lu75L2V5YaF5a6544CC6Iul6K+v5pS25pys6YKu5Lu277yM6K+35LuO57O757uf5Lit5rC4
5LmF5oCn5Yig6Zmk5pys6YKu5Lu25Y+K5omA5pyJ6ZmE5Lu277yM5bm25Lul5Zue5aSN6YKu5Lu2
55qE5pa55byP5Y2z5Yi75ZGK55+l5Y+R5Lu25Lq644CC5peg5rOV5L+d6K+B5LqS6IGU572R6YCa
5L+h5Y+K5pe244CB5a6J5YWo44CB5peg6K+v5oiW6Ziy5q+S44CC5Y+R5Lu25Lq65a+55Lu75L2V
6ZSZ5ryP5Z2H5LiN5om/5ouF6LSj5Lu744CCDQo=
