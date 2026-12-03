Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=222.66.158.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796287935;
	b=vhumQgRQdZhhuD7LT8dEo1dBVLuWXs2s6xxEB+Ijvmnc27+09AMngzjnW/lFzza55xhH
	 JE9vYo1aJmaZpITIXKNB7xTRE6gxarpMnMV6GA1j0fs21/ZLDz5a73YY39q6qoQFM3qOI
	 JO0v9i0ynxBRxGZ4uYTLn+hFKjM27nVzS6/90LpRzqCgwvd/Cu7R+D0r+qMqyxFZJL3pj
	 guwpuJe2wTuaMW05cjdSriKp77dNeiyW/7fkmNy2Ff1+ktaiPOke5Jr1LlYvzK1tJGB9h
	 q4AuFyTg1vJO521JCXvZLB5Y+52m2C9TJbeiR3ySiEhrvuMz/7tCNjYhhcYw/dzSG1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796287935;
	h=DMARC-Filter:Received:Received:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-exchange-messagesentrepresentingtype:
	 x-ms-exchange-transport-fromentityheader:x-originating-ip:
	 Content-Type:Content-ID:Content-Transfer-Encoding:MIME-Version:X-MAIL:
	 DKIM-Signature;
	bh=1VGZdcih2YR8d+xAKNs09kob5kDIBqtFEhxiNbWW73E=;
	b=aq5fA4rbD6yEmRpMrMQz5A3a+Dz97rTf7Q9OAhLUEaEMMY0NFYoQUTTeO15MzfzX9jnD
	 qLO0u3H2VGeXnRGuJCXmpi8GtdhRwjamXvw31DsJlo0/37BgF7LGphF/zvcWlamnZTkwm
	 wLFc6q3gffJvYMID+iZzKq8aBUrCqXCW7+N+lVmImUO6gaxiBXBrnXRlobCuH76+wp4n5
	 kxZyZjPttLPlt0GVN+fIkErVu6U5GUff74tq/fOaZbEW+INwH7Y9hYvnJTWoRJtuukoIv
	 9afJJilMFfvS/VhIHSeZqIp1TBrx16G0iw+n6+18ktDNowGTrXCQhxGXLnwchm7V2iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=unisoc.com;
	spf=pass smtp.mailfrom=unisoc.com;
	dkim=pass header.d=unisoc.com header.i=@unisoc.com header.a=rsa-sha256 header.s=default header.b=iVZaNg4B;
	arc=none smtp.remote-ip=222.66.158.135
Received: from SHSQR01.spreadtrum.com (unknown [222.66.158.135])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFEEA606A32F
	for <dm-devel@lists.linux.dev>; Thu,  3 Dec 2026 08:52:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DFEEA606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=unisoc.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=unisoc.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=unisoc.com header.i=@unisoc.com header.a=rsa-sha256 header.s=default header.b=iVZaNg4B
Received: from dlp.unisoc.com ([10.29.3.83])
	by SHSQR01.spreadtrum.com with ESMTPS id 6B38peUp078454
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NO);
	Thu, 3 Dec 2026 16:51:40 +0800 (+08)
	(envelope-from weijiang.zhou@unisoc.com)
Received: from SHDLP.spreadtrum.com (shmbx06.spreadtrum.com [10.0.1.11])
	by dlp.unisoc.com (SkyGuard) with ESMTPS id 4jg7ds4Chwz1VVX;
	Thu,  3 Dec 2026 16:51:29 +0800 (CST)
Received: from zeshmbx08.spreadtrum.com (10.29.3.106) by
 shmbx06.spreadtrum.com (10.0.1.11) with Microsoft SMTP Server (TLS) id
 15.0.1497.48; Thu, 3 Dec 2026 16:51:40 +0800
Received: from zeshmbx08.spreadtrum.com ([fe80::e01e:2441:3a50:dadb]) by
 zeshmbx08.spreadtrum.com ([fe80::e01e:2441:3a50:dadb%17]) with mapi id
 15.00.1497.048; Thu, 3 Dec 2026 16:51:40 +0800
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
Subject: [RFC PATCH v2 1/4] dm-verity: don't restart or panic on errors during
 system shutdown
Thread-Topic: [RFC PATCH v2 1/4] dm-verity: don't restart or panic on errors
 during system shutdown
Thread-Index: AQHdgwOD2CpGWukFWE6qTfxuUYElUw==
Date: Thu, 3 Dec 2026 08:51:40 +0000
Message-ID: <caa4c4177e63b57a36b97f34503962aa@zeshmbx08.spreadtrum.com>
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
Content-ID: <81BA292EC362FA459FF26E0F4C5A9A1A@unisoc.com>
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
X-MAIL:SHSQR01.spreadtrum.com 6B38peUp078454
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=unisoc.com;
	s=default; t=1796287930;
	bh=1VGZdcih2YR8d+xAKNs09kob5kDIBqtFEhxiNbWW73E=;
	h=From:To:CC:Subject:Date:References:In-Reply-To;
	b=iVZaNg4BCCjVItHEfLir4SGxe/RjGLKrNc8igGCySbtoMMx3RkY5ggbncPJb5b357
	 vzO8/jPBjiWS09zWtmqvzjJy7rRu9oLK1Vi+WGNYIVxd2hc8pdN0V9fdh4doDxGzUA
	 1pAsRbvArh96b/ZAWnjqT99w6YsConqaqj+wnGuotKxgJ22zrQJFFsQI1NQlEdqr2o
	 98B6jZwUUmtP0ZNq+WTPGhdVmq/7A5UIJ7X5R685ikQN09Uked2YTd5pmxiKI0W/Jz
	 cf85/JVDpZgK1hP6wAvGIPYS58crzfkEC9oANBiT9hXw6Og+4IF9afLHbA78y6seZV
	 6HE00Ha8RyUng==

WyBUaGlzIGlzIHVwc3RyZWFtIGNvbW1pdCA0NzkzMGQxMjM2ZDIgKCJkbS12ZXJpdHk6IGRvbid0
IHJlc3RhcnQgb3IKICBwYW5pYyBvbiBlcnJvcnMgZHVyaW5nIHN5c3RlbSBzaHV0ZG93biIpLCBi
YWNrcG9ydGVkIHRvIDYuMTggc28gdGhhdAogIHRoZSByZXN0IG9mIHRoaXMgc2VyaWVzIGNhbiBi
ZSBidWlsdCBhbmQgdGVzdGVkIG9uIG91ciBicmFuY2guICBJdCBpcwogIG5vdCBpbnRlbmRlZCBh
cyBhIGR1cGxpY2F0ZSB1cHN0cmVhbSBjaGFuZ2UuIF0KCkNvbW1pdCAyNTJiZDEyNTYzOTYgKCJk
bSB2ZXJpdHk6IHNraXAgdmVyaXR5IHdvcmsgaWYgSS9PIGVycm9yIHdoZW4gc3lzdGVtCmlzIHNo
dXR0aW5nIGRvd24iKSBzdG9wcGVkIEkvTyBlcnJvcnMgZHVyaW5nIHNodXRkb3duIGZyb20gdHJp
Z2dlcmluZyBhCnJlc3RhcnQsIHNpbmNlIGRldmljZXMgbWF5IGxlZ2l0aW1hdGVseSBiZSBnb25l
IGJ5IHRoZW4uIEVycm9ycyB0aGF0IHJlYWNoCnZlcml0eV9oYW5kbGVfZXJyKCksIGUuZy4gdGhy
b3VnaCBhIGZhaWxlZCBoYXNoIGJsb2NrIHJlYWQgZm9sbG93ZWQgYnkgYQpmYWlsZWQgRkVDIGF0
dGVtcHQsIGFyZSBub3QgY292ZXJlZCBhbmQgc3RpbGwgY2FsbCBrZXJuZWxfcmVzdGFydCgpIG9y
CnBhbmljKCkuCgpEdXJpbmcgYSByZWJvb3QgdGhhdCBpcyBib3RoIHdyb25nIChub3RoaW5nIGlz
IGNvcnJ1cHQpIGFuZCBoYXJtZnVsOiBpdApyYWNlcyB3aXRoIHRoZSByZWJvb3QgYWxyZWFkeSBp
biBwcm9ncmVzcyBhbmQgcmVwbGFjZXMgaXRzIHJlYXNvbiB3aXRoCiJkbS12ZXJpdHkgZGV2aWNl
IGNvcnJ1cHRlZCIsIHdoaWNoIGJvb3Rsb2FkZXJzIHN1Y2ggYXMgQW5kcm9pZCdzIHRyZWF0IGFz
CmEgdmVyaXR5IGZhaWx1cmUgYW5kIHN3aXRjaCB0aGUgZGV2aWNlIHRvIEVJTyBtb2RlLgoKQXBw
bHkgdGhlIHNhbWUgc2h1dGRvd24gY2hlY2sgaW4gdmVyaXR5X2hhbmRsZV9lcnIoKS4gQ29ycnVw
dGlvbiBpcyBzdGlsbApsb2dnZWQsIHJlY29yZGVkIGluIGhhc2hfZmFpbGVkIGFuZCByZXBvcnRl
ZCB2aWEgdWV2ZW50LCBhbmQgdGhlIEkvTyBzdGlsbApmYWlscy4KClNpZ25lZC1vZmYtYnk6IEhv
bmd5dSBKaW4gPGhvbmd5dS5qaW5AdW5pc29jLmNvbT4KU2lnbmVkLW9mZi1ieTogd2Vpamlhbmcu
emhvdSA8d2VpamlhbmcuemhvdUB1bmlzb2MuY29tPgpTaWduZWQtb2ZmLWJ5OiBNaWt1bGFzIFBh
dG9ja2EgPG1wYXRvY2thQHJlZGhhdC5jb20+CkZpeGVzOiAyNTJiZDEyNTYzOTYgKCJkbSB2ZXJp
dHk6IHNraXAgdmVyaXR5IHdvcmsgaWYgSS9PIGVycm9yIHdoZW4gc3lzdGVtIGlzIHNodXR0aW5n
IGRvd24iKQpDYzogc3RhYmxlQHZnZXIua2VybmVsLm9yZwooY2hlcnJ5IHBpY2tlZCBmcm9tIGNv
bW1pdCA0NzkzMGQxMjM2ZDI5ODhjZGM1ODBjMTBkM2FmMjFiNmIwMmQ3ZWNlKQotLS0KIGRyaXZl
cnMvbWQvZG0tdmVyaXR5LXRhcmdldC5jIHwgMjcgKysrKysrKysrKysrKysrKysrLS0tLS0tLS0t
CiAxIGZpbGUgY2hhbmdlZCwgMTggaW5zZXJ0aW9ucygrKSwgOSBkZWxldGlvbnMoLSkKCmRpZmYg
LS1naXQgYS9kcml2ZXJzL21kL2RtLXZlcml0eS10YXJnZXQuYyBiL2RyaXZlcnMvbWQvZG0tdmVy
aXR5LXRhcmdldC5jCmluZGV4IDA4YTU4YTBiNWU0OWEuLmNkYWQyODUxMTg3N2UgMTAwNjQ0Ci0t
LSBhL2RyaXZlcnMvbWQvZG0tdmVyaXR5LXRhcmdldC5jCisrKyBiL2RyaXZlcnMvbWQvZG0tdmVy
aXR5LXRhcmdldC5jCkBAIC0xNjksNiArMTY5LDE1IEBAIHN0YXRpYyB2b2lkIHZlcml0eV9oYXNo
X2F0X2xldmVsKHN0cnVjdCBkbV92ZXJpdHkgKnYsIHNlY3Rvcl90IGJsb2NrLCBpbnQgbGV2ZWws
CiAJCSpvZmZzZXQgPSBpZHggPDwgKHYtPmhhc2hfZGV2X2Jsb2NrX2JpdHMgLSB2LT5oYXNoX3Bl
cl9ibG9ja19iaXRzKTsKIH0KIAorLyoKKyAqIFNraXAgdmVyaXR5IHdvcmsgaW4gcmVzcG9uc2Ug
dG8gSS9PIGVycm9yIHdoZW4gc3lzdGVtIGlzIHNodXR0aW5nIGRvd24uCisgKi8KK3N0YXRpYyBp
bmxpbmUgYm9vbCB2ZXJpdHlfaXNfc3lzdGVtX3NodXR0aW5nX2Rvd24odm9pZCkKK3sKKwlyZXR1
cm4gc3lzdGVtX3N0YXRlID09IFNZU1RFTV9IQUxUIHx8IHN5c3RlbV9zdGF0ZSA9PSBTWVNURU1f
UE9XRVJfT0ZGCisJCXx8IHN5c3RlbV9zdGF0ZSA9PSBTWVNURU1fUkVTVEFSVDsKK30KKwogLyoK
ICAqIEhhbmRsZSB2ZXJpZmljYXRpb24gZXJyb3JzLgogICovCkBAIC0yMTYsNiArMjI1LDE1IEBA
IHN0YXRpYyBpbnQgdmVyaXR5X2hhbmRsZV9lcnIoc3RydWN0IGRtX3Zlcml0eSAqdiwgZW51bSB2
ZXJpdHlfYmxvY2tfdHlwZSB0eXBlLAogCWlmICh2LT5tb2RlID09IERNX1ZFUklUWV9NT0RFX0xP
R0dJTkcpCiAJCXJldHVybiAwOwogCisJLyoKKwkgKiBEZXZpY2VzIG1heSBhbHJlYWR5IGJlIHF1
aWVzY2VkIChlLmcuIFVGUyBzZXQgb2ZmbGluZSBieSBpdHMKKwkgKiBzaHV0ZG93biBob29rKSwg
c28gYSBmYWlsdXJlIGhlcmUgZG9lcyBub3QgaW1wbHkgY29ycnVwdGlvbi4gIEZhaWwKKwkgKiB0
aGUgSS9PIGJ1dCBkbyBub3QgcmVzdGFydCBvciBwYW5pYywgd2hpY2ggd291bGQgYWxzbyBvdmVy
cmlkZSB0aGUKKwkgKiByZWJvb3QgcmVhc29uIG9mIHRoZSBzaHV0ZG93biBhbHJlYWR5IGluIHBy
b2dyZXNzLgorCSAqLworCWlmICh2ZXJpdHlfaXNfc3lzdGVtX3NodXR0aW5nX2Rvd24oKSkKKwkJ
cmV0dXJuIDE7CisKIAlpZiAodi0+bW9kZSA9PSBETV9WRVJJVFlfTU9ERV9SRVNUQVJUKQogCQlr
ZXJuZWxfcmVzdGFydCgiZG0tdmVyaXR5IGRldmljZSBjb3JydXB0ZWQiKTsKIApAQCAtNTkyLDE1
ICs2MTAsNiBAQCBzdGF0aWMgaW50IHZlcml0eV92ZXJpZnlfaW8oc3RydWN0IGRtX3Zlcml0eV9p
byAqaW8pCiAJcmV0dXJuIHI7CiB9CiAKLS8qCi0gKiBTa2lwIHZlcml0eSB3b3JrIGluIHJlc3Bv
bnNlIHRvIEkvTyBlcnJvciB3aGVuIHN5c3RlbSBpcyBzaHV0dGluZyBkb3duLgotICovCi1zdGF0
aWMgaW5saW5lIGJvb2wgdmVyaXR5X2lzX3N5c3RlbV9zaHV0dGluZ19kb3duKHZvaWQpCi17Ci0J
cmV0dXJuIHN5c3RlbV9zdGF0ZSA9PSBTWVNURU1fSEFMVCB8fCBzeXN0ZW1fc3RhdGUgPT0gU1lT
VEVNX1BPV0VSX09GRgotCQl8fCBzeXN0ZW1fc3RhdGUgPT0gU1lTVEVNX1JFU1RBUlQ7Ci19Ci0K
IHN0YXRpYyB2b2lkIHJlc3RhcnRfaW9fZXJyb3Ioc3RydWN0IHdvcmtfc3RydWN0ICp3KQogewog
CWtlcm5lbF9yZXN0YXJ0KCJkbS12ZXJpdHkgZGV2aWNlIGhhcyBJL08gZXJyb3IiKTsKLS0gCjIu
MzQuMQo=
