Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=222.66.158.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796361565;
	b=DqjgP/E/W/DHfCjG1cX+p8aZvnkIOVszdKPrVSvDK3kyHdCa8fhLlr2RuFWf9vTfpM5O
	 chHz1nhM0CvQqRLEwdzsurAM++NAP0fkGvNYn9arjpOPJB7JIFr8MmMwUmnFDzuH7WiHX
	 DjNtmcxuWsa+X16qXRSz3GYxlcZhGD5Uww9Vy1iOGTm8GmfATotSmHonRerQN1qIdFZUq
	 4fEO4+oV7tehVqX9YPBbbos3V+bmQG/GJhyF+ujOeqaF28r3yLS4DEFE3VDWdl+8U2HZ3
	 cD0ESWsCDgRaaPMQT/fG/fj7rxGwd+Fotd2q0I++WR14sZGrw7ZKXHUGQ0aN7bgJShw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796361565;
	h=DMARC-Filter:Received:Received:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-exchange-messagesentrepresentingtype:
	 x-ms-exchange-transport-fromentityheader:x-originating-ip:
	 Content-Type:Content-ID:Content-Transfer-Encoding:MIME-Version:X-MAIL:
	 DKIM-Signature;
	bh=N9VpORqSCnV5CgiGcea5n4ALZrfI4/YMDmxtLbhja78=;
	b=AZn0RXRadL+FIGVkIXtPyIBpIbyAlDR6L47oE40xN+2l9jUmoFjezSF9vS1XMrbENiQG
	 7Wgg1jN8UtmlE0hfOuTgGKdEEX4ABCOOc2z/1tlt+R7O1+Ukz5sDj2LWvM8GrDfWUteqS
	 DDaz+/S3L2l2kWAi2c04JOEsQaRJHYzjmn3T20AGGK2gpRo1yv9ABPRe+h9vSx1bcckYZ
	 eTkPKXzE+dF9PDgzqF4ebacUX/fqMeC8KztqQRxXEtcqbIOG/ZDTsC9igT6iJTea96obH
	 1Z7+1T/0jB0Z6urPRuy83i5XovVyMj7tpmiayYTXlgPaKGWPr67QmeK8ytxkWFPnJ6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=unisoc.com;
	spf=pass smtp.mailfrom=unisoc.com;
	dkim=pass header.d=unisoc.com header.i=@unisoc.com header.a=rsa-sha256 header.s=default header.b=isl5QBGY;
	arc=none smtp.remote-ip=222.66.158.135
Received: from SHSQR01.spreadtrum.com (unknown [222.66.158.135])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C36C8606A32C
	for <dm-devel@lists.linux.dev>; Fri,  4 Dec 2026 05:19:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C36C8606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=unisoc.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=unisoc.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=unisoc.com header.i=@unisoc.com header.a=rsa-sha256 header.s=default header.b=isl5QBGY
Received: from dlp.unisoc.com ([10.29.3.83])
	by SHSQR01.spreadtrum.com with ESMTPS id 6B45J41p080196
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NO);
	Fri, 4 Dec 2026 13:19:05 +0800 (+08)
	(envelope-from weijiang.zhou@unisoc.com)
Received: from SHDLP.spreadtrum.com (zeshmbx09.spreadtrum.com [10.29.3.107])
	by dlp.unisoc.com (SkyGuard) with ESMTPS id 4jgft35HVrz1VVX;
	Fri,  4 Dec 2026 13:18:51 +0800 (CST)
Received: from zeshmbx08.spreadtrum.com (10.29.3.106) by
 zeshmbx09.spreadtrum.com (10.29.3.107) with Microsoft SMTP Server (TLS) id
 15.0.1497.48; Fri, 4 Dec 2026 13:19:04 +0800
Received: from zeshmbx08.spreadtrum.com ([fe80::e01e:2441:3a50:dadb]) by
 zeshmbx08.spreadtrum.com ([fe80::e01e:2441:3a50:dadb%17]) with mapi id
 15.00.1497.048; Fri, 4 Dec 2026 13:19:04 +0800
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
Subject: [RFC PATCH v3 0/3] dm-verity: fix FEC recovery of hash blocks and
 spurious corruption policy
Thread-Topic: [RFC PATCH v3 0/3] dm-verity: fix FEC recovery of hash blocks
 and spurious corruption policy
Thread-Index: AQHdg676VGVXlOem9UyT4UDQ0hb17Q==
Date: Fri, 4 Dec 2026 05:19:04 +0000
Message-ID: <f55322e3a71277d927476ddb372064e0@zeshmbx08.spreadtrum.com>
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
In-Reply-To: <20261203184146.GC2267@sol>
Accept-Language: zh-CN, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-exchange-messagesentrepresentingtype: 1
x-ms-exchange-transport-fromentityheader: Hosted
Content-Type: text/plain; charset="utf-8"
Content-ID: <6DB46A5E2F3DE84989CD82AB1790E79E@unisoc.com>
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
X-MAIL:SHSQR01.spreadtrum.com 6B45J41p080196
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=unisoc.com;
	s=default; t=1796361552;
	bh=N9VpORqSCnV5CgiGcea5n4ALZrfI4/YMDmxtLbhja78=;
	h=From:To:CC:Subject:Date:References:In-Reply-To;
	b=isl5QBGYO34bQCo3dJhlrJtYk41W9ENuAwM79rKhG47b0iMfk5XjyB8r/qEeI7FJb
	 41qUmPKTx5xlb6CuQ6flK5MYSYnBvXeXh93KI2cVTlEkGsl7NIBYltnt1dW/b31qoG
	 KXr31v2fHsGv4lDn0hUvo9T3ysbAwo6bIXPgTay8eK7AbRKYb2zgOBZrGLmHltQHaq
	 8kF5gr85ZxZwduZByxe48oYrFblMuM+kdVcyEFbs0VeaDbw/QRGuFB8ALczx8weA2K
	 LZ2uuRyuxsVNecBEIyzOS6cJ0vN8Nsiiir4KBidzuqAJVCmJD8X2PXV54eBFivQ4fB
	 ZGk8Fe9/Dt0Zg==

VGhpcyBzZXJpZXMgZml4ZXMgdHdvIHByb2JsZW1zIGluIGRtLXZlcml0eSdzIEZFQyBlcnJvciBy
ZWNvdmVyeSB0aGF0IGNhbgp0dXJuIGEgcmVjb3ZlcmFibGUgSS9PIGVycm9yIGludG8gYSByZWJv
b3Qgb3IgYSBwYW5pYy4KCjEuIENvbW1pdCA1MWJhMTRmYjM2OGUgKCJkbS12ZXJpdHk6IGRvIGZv
cndhcmQgZXJyb3IgY29ycmVjdGlvbiBvbgogICBtZXRhZGF0YSBJL08gZXJyb3JzIikgcmVjb3Zl
cnMgYSBmYWlsZWQgaGFzaCBibG9jayByZWFkIGJ5IGFsbG9jYXRpbmcKICAgdGhlIGJsb2NrIHdp
dGggZG1fYnVmaW9fbmV3KCkgYW5kIGRlY29kaW5nIGludG8gaXQgd2l0aAogICB2ZXJpdHlfZmVj
X2RlY29kZSgpLiAgZG1fYnVmaW9fbmV3KCkgaW5zZXJ0cyB0aGF0IGJ1ZmZlciBpbnRvIHRoZQog
ICBjYWNoZSBiZWZvcmUgaXQgaXMgZmlsbGVkLCBzbyBhIGNvbmN1cnJlbnQgcmVhZGVyIC0gaW5j
bHVkaW5nIEZFQydzIG93bgogICBlcmFzdXJlIGxvb2t1cHMgdGhyb3VnaCB0aGUgc2FtZSBidWZp
byBjbGllbnQgLSBjYW4gaGFzaCB1bmluaXRpYWxpemVkCiAgIGNvbnRlbnRzIGFuZCByZXBvcnQg
Y29ycnVwdGlvbiBmb3IgYSBtZXJlIEkvTyBlcnJvci4gIFBhdGNoIDEgYWRkcwogICBkbV9idWZp
b19uZXdfZmlsbGVkKCksIHdoaWNoIHBvcHVsYXRlcyB0aGUgYnVmZmVyIGJlZm9yZSBpdCBiZWNv
bWVzCiAgIHZpc2libGUgaW4gdGhlIGNhY2hlLCBhbmQgcGF0Y2ggMiBkZWNvZGVzIGludG8gdGhl
IHBlci1JL08gcHJpdmF0ZQogICBvdXRwdXQgYnVmZmVyIGFuZCBwdWJsaXNoZXMgdGhlIGNvcnJl
Y3RlZCBibG9jayB3aXRoCiAgIGRtX2J1ZmlvX25ld19maWxsZWQoKSBvbmx5IGFmdGVyIGl0IGhh
cyBiZWVuIGRlY29kZWQgYW5kIGhhc2ggdmVyaWZpZWQuCgoyLiBmZWNfcmVhZF9idWZzKCkgd2Fs
a3MgdGhlIGhhc2ggdHJlZSBvbmx5IHRvIGZpbmQgb3V0IHdoaWNoIGJsb2NrcyBvZgogICB0aGUg
UlMgY29kZXdvcmQgYXJlIGVyYXN1cmVzLiAgVGhhdCB3YWxrIGlzIHNwZWN1bGF0aXZlLCB5ZXQg
YQogICB2ZXJpZmljYXRpb24gZmFpbHVyZSBkdXJpbmcgaXQgZ29lcyB0aHJvdWdoIHZlcml0eV9o
YW5kbGVfZXJyKCkgYW5kIGNhbgogICByZXN0YXJ0IG9yIHBhbmljIHRoZSBtYWNoaW5lIGluc3Rl
YWQgb2YgZGVncmFkaW5nIHRvIGNvcnJlY3Rpb24KICAgd2l0aG91dCBlcmFzdXJlIGluZm9ybWF0
aW9uLiAgUGF0Y2ggMyBzdXBwcmVzc2VzIHRoZSBjb3JydXB0aW9uIHBvbGljeQogICB3aGlsZSB0
aGUgd2FsayBydW5zLgoKVGhlIHNlcmllcyBpcyByZWJhc2VkIG9uIGxpbnV4LWRtIGZvci1uZXh0
ICgyZWU3OGU5NmNhMTgpIGFuZCBnZW5lcmF0ZWQKd2l0aCAnZ2l0IGZvcm1hdC1wYXRjaCAtLWJh
c2UnLCBzbyB0aGUgYmFzZS1jb21taXQgaXMgcmVjb3JkZWQgYmVsb3cuICBJdApyZXBsYWNlcyB0
aGUgdjIgc2VyaWVzOyB0aGUgc2h1dGRvd24gZml4IHRoYXQgd2FzIHBhcnQgb2YgdjIgaXMgbm93
CnVwc3RyZWFtIGFzIDQ3OTMwZDEyMzZkMiAoImRtLXZlcml0eTogZG9uJ3QgcmVzdGFydCBvciBw
YW5pYyBvbiBlcnJvcnMKZHVyaW5nIHN5c3RlbSBzaHV0ZG93biIpIGFuZCBpcyBkcm9wcGVkIGhl
cmUuCgpDb21tZW50cyB3ZWxjb21lLiAgVGhlIHNlcmllcyBhcHBsaWVzIGNsZWFubHkgdG8gMmVl
NzhlOTZjYTE4IGFuZCBidWlsZHMKd2l0aCBDT05GSUdfRE1fVkVSSVRZX0ZFQyBlbmFibGVkIGFu
ZCBkaXNhYmxlZCAoeDg2XzY0LCBnY2MgMTEuNCwgVz0xLCBubwp3YXJuaW5ncykuICBJIGhhdmUg
bm90IHJ1biBhIGZhdWx0LWluamVjdGlvbiB0ZXN0IG9uIGEgZGV2aWNlIHdpdGggRkVDCmVuYWJs
ZWQuCgpXZWlqaWFuZyBaaG91ICgzKToKICBkbS1idWZpbzogc3VwcG9ydCBhdG9taWMgcHVibGlj
YXRpb24gb2YgcHJlLWZpbGxlZCBidWZmZXJzCiAgZG0tdmVyaXR5OiBwcmV2ZW50IEZFQyBmcm9t
IHB1Ymxpc2hpbmcgdW5pbml0aWFsaXplZCBoYXNoIGJsb2NrcwogIGRtLXZlcml0eTogYXZvaWQg
Y29ycnVwdGlvbiBwb2xpY3kgZHVyaW5nIEZFQyBlcmFzdXJlIGxvb2t1cAoKIGRyaXZlcnMvbWQv
ZG0tYnVmaW8uYyAgICAgICAgIHwgNTYgKysrKysrKysrKysrKysrKystLS0tCiBkcml2ZXJzL21k
L2RtLXZlcml0eS1mZWMuYyAgICB8IDU1ICsrKysrKysrKysrKysrKy0tLS0tLQogZHJpdmVycy9t
ZC9kbS12ZXJpdHktZmVjLmggICAgfCAgNyArKysKIGRyaXZlcnMvbWQvZG0tdmVyaXR5LXRhcmdl
dC5jIHwgOTEgKysrKysrKysrKysrKysrKysrKysrKysrKysrKystLS0tLS0KIGRyaXZlcnMvbWQv
ZG0tdmVyaXR5LmggICAgICAgIHwgIDcgKysrCiBpbmNsdWRlL2xpbnV4L2RtLWJ1ZmlvLmggICAg
ICB8IDE3ICsrKysrKy0KIDYgZmlsZXMgY2hhbmdlZCwgMTkzIGluc2VydGlvbnMoKyksIDQwIGRl
bGV0aW9ucygtKQoKCmJhc2UtY29tbWl0OiAyZWU3OGU5NmNhMTg5NGNiZmUwMGVmZjFlNGZmMjRh
OTMyMTUzMzdmCi0tIAoyLjQzLjAud2luZG93cy4xCg==
