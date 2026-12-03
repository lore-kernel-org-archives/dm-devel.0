Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=222.66.158.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796296052;
	b=R8z0pSUohx+fR86670Yde351YFJBnFlivwN5dBhnOh9X4CE4CnyLdAwadD8kDTYhfXSN
	 FGM9W17S+2MOo+E0++5Il9mMkKye7iBQn94Fwwotxc7/7Pszxk9n34O9KvWK6Drx1++rw
	 0Icbg/XH+c1ts+JeFj0EMrl7hH+bVMScuKMfkkYdFJtLCZNBgEfOZulFV0omZWywyeKMY
	 oKTe+HeHc2cQQvpjimUqs6nwDR8erRhAG57E16HHpZ0nh2vhwFMerRvUCAeYd1PrlqlfH
	 /uFi8+wC8ESq2oti8QVaNrdS9PN0fKlJkBbuMqgYwR6sibddwfYmlQsGJg06J8vtswQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796296052;
	h=DMARC-Filter:Received:Received:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-exchange-messagesentrepresentingtype:
	 x-ms-exchange-transport-fromentityheader:x-originating-ip:
	 Content-Type:Content-ID:Content-Transfer-Encoding:MIME-Version:X-MAIL:
	 DKIM-Signature;
	bh=iNEmcMhiiEbUHx0DeWm3EbSbnpLSTCakjC1TFWcmLvc=;
	b=y2y+cfQchlhjsyAFWSqxdjkEsUZFGVIi28mYOuXmgSNX48IzlKNH1cXf509S7nZ7IYB+
	 qWpocjeqVKJ3kcHjDCCLihmeg01V/rHteeFxmPuHOQPnXxIT0aE3nlOOgaSqihBRdCZrS
	 dkwit5LulyQosGIi5rpPqglFkkRH6NU1FW3yTCz6gcEDq4Y96Ri4GRMl43HTiE/3fLuN/
	 sM2NtBqXdllRgOSBAOGSGLprdGEta/duYomq3d4Vgswhc+ObuRuoSj0Z6xJ6IR0WqmpHB
	 P6yS9ZImOQ6HvEY9RqhpnJ9jjHYKZfllyWG5nsm/yPAo5Hl8Ac7FNzS4Dp57LqdJj7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=unisoc.com;
	spf=pass smtp.mailfrom=unisoc.com;
	dkim=pass header.d=unisoc.com header.i=@unisoc.com header.a=rsa-sha256 header.s=default header.b=rqB+f7UL;
	arc=none smtp.remote-ip=222.66.158.135
Received: from SHSQR01.spreadtrum.com (mx1.unisoc.com [222.66.158.135])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8695E606A332
	for <dm-devel@lists.linux.dev>; Thu,  3 Dec 2026 11:07:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8695E606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=unisoc.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=unisoc.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=unisoc.com header.i=@unisoc.com header.a=rsa-sha256 header.s=default header.b=rqB+f7UL
Received: from dlp.unisoc.com ([10.29.3.83])
	by SHSQR01.spreadtrum.com with ESMTPS id 6B3B79Ck032905
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NO);
	Thu, 3 Dec 2026 19:07:09 +0800 (+08)
	(envelope-from weijiang.zhou@unisoc.com)
Received: from SHDLP.spreadtrum.com (unknown [10.29.3.70])
	by dlp.unisoc.com (SkyGuard) with ESMTPS id 4jgBfB30HDz1VVX;
	Thu,  3 Dec 2026 19:06:58 +0800 (CST)
Received: from zeshmbx08.spreadtrum.com (10.29.3.106) by
 zeshmbx13.spreadtrum.com (10.29.3.70) with Microsoft SMTP Server (TLS) id
 15.0.1497.48; Thu, 3 Dec 2026 19:07:09 +0800
Received: from zeshmbx08.spreadtrum.com ([fe80::e01e:2441:3a50:dadb]) by
 zeshmbx08.spreadtrum.com ([fe80::e01e:2441:3a50:dadb%17]) with mapi id
 15.00.1497.048; Thu, 3 Dec 2026 19:07:09 +0800
From: =?utf-8?B?5ZGo5Lyf5rGfIChXZWlqaWFuZyBaaG91KQ==?=
	<weijiang.zhou@unisoc.com>
To: Eric Biggers <ebiggers@kernel.org>
CC: Mikulas Patocka <mpatocka@redhat.com>,
        "dm-devel@lists.linux.dev"
	<dm-devel@lists.linux.dev>,
        "samitolvanen@google.com"
	<samitolvanen@google.com>,
        "agk@redhat.com" <agk@redhat.com>,
        "snitzer@kernel.org" <snitzer@kernel.org>,
        "bmarzins@redhat.com"
	<bmarzins@redhat.com>,
        =?utf-8?B?6YeR57qi5a6HIChIb25neXUgSmluKQ==?=
	<hongyu.jin@unisoc.com>,
        =?utf-8?B?5ZC056Wl56aEIChYaWFuZ2x1IFd1KQ==?=
	<Xianglu.Wu@unisoc.com>,
        =?utf-8?B?5ZC05ZGo6ZWcIChKdXN0aW4gV3Up?=
	<Justin.Wu@unisoc.com>,
        =?utf-8?B?6IC/5oWI54aZIChDaXhpIEdlbmcvMTAwMzkp?=
	<Cixi.Geng1@unisoc.com>
Subject: Re: [RFC PATCH v2 0/4] dm-verity: fix FEC turning I/O errors into
 corruption reports
Thread-Topic: [RFC PATCH v2 0/4] dm-verity: fix FEC turning I/O errors into
 corruption reports
Thread-Index: AQHdgs6IEyoEp7fDhEi97M5OIUstRLdLJ0RH
Date: Thu, 3 Dec 2026 11:07:09 +0000
Message-ID: <6e1ac631ecc44f41a38e8734cfffaca6@zeshmbx08.spreadtrum.com>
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
Content-ID: <21BCAA58970FC749BC6E1472688E6F4D@unisoc.com>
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
X-MAIL:SHSQR01.spreadtrum.com 6B3B79Ck032905
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=unisoc.com;
	s=default; t=1796296044;
	bh=iNEmcMhiiEbUHx0DeWm3EbSbnpLSTCakjC1TFWcmLvc=;
	h=From:To:CC:Subject:Date:References:In-Reply-To;
	b=rqB+f7ULjdGzC/Bexx/8knSitjHEiP5X8xUxq9MytUMWe51LdHRQ9BXh8PLjnBKm5
	 trczJyivxQyKZPYK6rWjEt+bnTMZQMqGKKjivmofgtZ/rI0jwpwq7yyCcunCXN1d1z
	 rTNAablVa1gGjep8e567Xtx58hYx4GU7Wws1DwrGOs/X4USNEjA8AoKa5bnpd5quAX
	 OTWQ0D9fGmJDN3gDbot369MEQFdnP6wT1gZAAjBOI5XSyj/Wkxab9du0u64vQ72IkV
	 IvLfhbw+zUpq6u0dXzggrF3skNnPUANcaH0uSxFCVvZQwVdRMQdTz/D8m8vgMBU/Xf
	 LF3Q8K4wZDEHw==

SGkgRXJpYywKCkEgcXVpY2sgbm90ZSB0byBsZXQgeW91IGtub3cgdGhhdCB3ZSBoYXZlIHJlc2Vu
dCB0aGUgc2VyaWVzIGFzCltSRkMgUEFUQ0ggdjIgMC80IC0gNC80XSAodGhpcyB0aHJlYWQpLCBp
bmxpbmUgdGhpcyB0aW1lLCBmb2xsb3dpbmcKeW91ciBmZWVkYmFjayBvbiB0aGUgZm9ybWF0LiAg
T3VyIG1haWwgdGVhbSBoYXMgYWxzbyByZW1vdmVkIHRoZQpjb3Jwb3JhdGUgZm9vdGVyIHRoYXQg
YXNrZWQgcmVjaXBpZW50cyB0byBkZWxldGUgdGhlIGVtYWlscy4KCkNvdWxkIHlvdSBjb25maXJt
IHRoZSBmaXZlIG1lc3NhZ2VzIGFycml2ZWQgaW50YWN0IC0gaS5lLiB0aGUgcGF0Y2hlcwphcHBs
eSBjbGVhbmx5IGFuZCB0aGVyZSBhcmUgbm8gbGVmdG92ZXIgZm9ybWF0dGluZyBwcm9ibGVtcz8g
IElmIHRoZQp3aGl0ZXNwYWNlIG9yIGFueXRoaW5nIGVsc2Ugc3RpbGwgbG9va3Mgb2ZmIG9uIHlv
dXIgc2lkZSwgd2Ugd2lsbCBmaXgKaXQgcmlnaHQgYXdheS4KCk5vIHJ1c2ggb24gdGhlIHJldmll
dyBpdHNlbGY7IGFzIGJlZm9yZSwgd2UgYXJlIGdsYWQgdG8gcmV3b3JrIHRoZQpzZXJpZXMgaW4g
d2hpY2hldmVyIGRpcmVjdGlvbiB5b3UgcHJlZmVyLCBhbmQgd2UgaGF2ZSBkZXZpY2VzIHRoYXQK
cmVwcm9kdWNlIHRoZSBwcm9ibGVtIGZvciB2ZXJpZmljYXRpb24uCgpUaGFua3MgYWdhaW4sCldl
aWppYW5nIFpob3UK
