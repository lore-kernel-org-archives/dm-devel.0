Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=222.66.158.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796287935;
	b=lwTXeG8yCRR+/7Vmmii1xXExi+6PKQiDm0y5ToEeCb3KhWUJKE5rgtTNYkaFCwXYtv5k
	 XwpL09+7ijCZGP+IklvoKLnkxn4r+196Yxwwurv50IxMzTSU5sTvSQuVNFy0ZfU7dqMzj
	 QSKrIfD6dH5CI4QuukretyImlj3DvEP7QXg6dpyxYz31ONW/3YUkhtFKok1G565wCphKv
	 MQLwLSrmzEL8Tiz3uPKEXFcxfZ2k6Gv46CNMRVZcDgOFC/pwfdPbc4fQcj9bmHI+o3ZBc
	 F/lQBLVhJC3qQ8V4OAilKpfTMsRWsU8nc1yrn70+MAzhUOH+RDhKqRjqaGGxuZjcqDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796287935;
	h=DMARC-Filter:Received:Received:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-exchange-messagesentrepresentingtype:
	 x-ms-exchange-transport-fromentityheader:x-originating-ip:
	 Content-Type:Content-ID:Content-Transfer-Encoding:MIME-Version:X-MAIL:
	 DKIM-Signature;
	bh=cH+0KiLeQ2M7igDYeKNdRMsQxxjSq+R2McdmfqgzvTs=;
	b=ZjYpW7pvE0YW7TW0Hg4uvmQw3XHXnJ2MM6CYc5c8R0epOTfz5QD8JZhzWePWmGy3dmEY
	 bVQjUti908faD+Kf3ucE3XbdM/TUD5opxRb2OecB2J3wUzx96bUhHl10K1zBZn9GVIXXn
	 E1IhzlWekkEc/EXj5ihyvj+TMrXb/h2rmB0Y/rY3qB/3Dz+JL8blWXSjprCmGs5Ctg6cF
	 av6ZBkBuhWj8d9aaM3NWlfSPH/tEzMPVkuM0ya3S580Oym/NKmiGnpCy1o4ayCX3Y/IY0
	 2cvoHFAvWHHAXKqgoc9R+myVAwEfJexYk5oBCyV0mUn4ML/rJIxl5zFWrAjG45ZCH5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=unisoc.com;
	spf=pass smtp.mailfrom=unisoc.com;
	dkim=pass header.d=unisoc.com header.i=@unisoc.com header.a=rsa-sha256 header.s=default header.b=AhbCG72U;
	arc=none smtp.remote-ip=222.66.158.135
Received: from SHSQR01.spreadtrum.com (unknown [222.66.158.135])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFBA9606A322
	for <dm-devel@lists.linux.dev>; Thu,  3 Dec 2026 08:52:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BFBA9606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=unisoc.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=unisoc.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=unisoc.com header.i=@unisoc.com header.a=rsa-sha256 header.s=default header.b=AhbCG72U
Received: from dlp.unisoc.com ([10.29.3.83])
	by SHSQR01.spreadtrum.com with ESMTPS id 6B38pb2q077975
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NO);
	Thu, 3 Dec 2026 16:51:37 +0800 (+08)
	(envelope-from weijiang.zhou@unisoc.com)
Received: from SHDLP.spreadtrum.com (shmbx07.spreadtrum.com [10.0.1.12])
	by dlp.unisoc.com (SkyGuard) with ESMTPS id 4jg7dp0FWQz1VVX;
	Thu,  3 Dec 2026 16:51:26 +0800 (CST)
Received: from zeshmbx08.spreadtrum.com (10.29.3.106) by
 shmbx07.spreadtrum.com (10.0.1.12) with Microsoft SMTP Server (TLS) id
 15.0.1497.48; Thu, 3 Dec 2026 16:51:37 +0800
Received: from zeshmbx08.spreadtrum.com ([fe80::e01e:2441:3a50:dadb]) by
 zeshmbx08.spreadtrum.com ([fe80::e01e:2441:3a50:dadb%17]) with mapi id
 15.00.1497.048; Thu, 3 Dec 2026 16:51:37 +0800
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
Subject: [RFC PATCH v2 0/4] dm-verity: fix FEC turning I/O errors into
 corruption reports
Thread-Topic: [RFC PATCH v2 0/4] dm-verity: fix FEC turning I/O errors into
 corruption reports
Thread-Index: AQHdgwOBUcSM2QYBdEW8WHB/5Owjxw==
Date: Thu, 3 Dec 2026 08:51:36 +0000
Message-ID: <35bcc428f6c0956f414a394d333e8e63@zeshmbx08.spreadtrum.com>
References: <27b2dc50d3bb497ea3f3f84e7e4b271c@zeshmbx08.spreadtrum.com>
	<5188c1e8-c08a-2a56-7e4c-1d84aba4df35@redhat.com>
	<179436615557.34024.8414792860115638345@unisoc.com>
	<c610cc13-cffb-45eb-6750-40a814d60efd@redhat.com>
	<CABCJKucwN7yMAp_cgcyJaFJ=XjKPz-rZ5wc=nKe53Dk2dURVQg@mail.gmail.com>
	<20261113053639.GA76778@sol>
	<6b4ac19a42ce4297ae89ae0ae2fea674@zeshmbx08.spreadtrum.com>
	<f43b60591b5d49a4b815c5442233f105@zeshmbx08.spreadtrum.com>
	<20261202190429.GC338490@google.com>
In-Reply-To: <20261202190429.GC338490@google.com>
Accept-Language: zh-CN, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-exchange-messagesentrepresentingtype: 1
x-ms-exchange-transport-fromentityheader: Hosted
Content-Type: text/plain; charset="utf-8"
Content-ID: <A28EB8E89F1B1F45BF556A7CC9961F2E@unisoc.com>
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
X-MAIL:SHSQR01.spreadtrum.com 6B38pb2q077975
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=unisoc.com;
	s=default; t=1796287929;
	bh=cH+0KiLeQ2M7igDYeKNdRMsQxxjSq+R2McdmfqgzvTs=;
	h=From:To:CC:Subject:Date:References:In-Reply-To;
	b=AhbCG72UanCKw0hD07y06tHyw6ddAK+qm3W8wSzbyDIoSYtklNBSr3fR21rpwvwky
	 ot8UO0+noh953Tz/Agf4mp603ojt+9ML1zHoucKOoZE/PEXDLoTLhRQh9Smx/Sfhkv
	 dBBISZoKTRKNDT6ww8yNNRqcAxdEISPmxiAyZnTVrnaOzZa1QRMG77WuSTPkJj3ZC7
	 3sMCnx+CBrovv5ubox+eOY/RnqTw+Sb/KGdKRw3lLD0Zy26RLt9q9PvNkIk8WETSz9
	 4Kv+QWGzOj3G9xO56WVfqpf73d4m6usumLC02tmGvmdb2mSSeoPH7NdeL6xYHRhdip
	 4roXnSQTntm6w==

SGkgRXJpYywgTWlrdWxhcywKClRoYW5rcywgRXJpYywgZm9yIGNvbmZpcm1pbmcgdGhhdCB0aGUg
c2VyaWVzIGFycml2ZWQgYW5kIGZvciB0aGUgcG9pbnRlcnMKYWJvdXQgdGhlIGZvcm1hdC4gIEFz
IHJlcXVlc3RlZCwgdGhpcyBpcyB0aGUgc2FtZSBmb3VyLXBhdGNoIHNlcmllcyB0aGF0CndhcyBw
cmV2aW91c2x5IHNlbnQgYXMgYXR0YWNobWVudHMgb24gTm92IDE5LCBub3cgcmVzZW50IGlubGlu
ZSBpbiB0aGUKc3RhbmRhcmQgZm9ybWF0IGRlc2NyaWJlZCBpbiBEb2N1bWVudGF0aW9uL3Byb2Nl
c3Mvc3VibWl0dGluZy1wYXRjaGVzLnJzdC4KTm90aGluZyBpbiB0aGUgY29kZSBoYXMgY2hhbmdl
ZCBzaW5jZSB0aGVuOyBvbmx5IHRoZSBjb21taXQgbWVzc2FnZXMgd2VyZQpyZWZvcm1hdHRlZCBh
bmQgdGhlIGludGVybmFsIHRhZ3MgcmVtb3ZlZC4KClRoZSBzZXJpZXMgaW1wbGVtZW50cyB0aGUg
YXBwcm9hY2ggRXJpYyByZWNvbW1lbmRlZCBvbiBOb3YgMTM6IEZFQyBkZWNvZGVzCmludG8gdGhl
IHBlci1JL08gZmlvLT5vdXRwdXQgYnVmZmVyIGZpcnN0IGFuZCBwb3B1bGF0ZXMgdGhlIGNhY2hl
CmF0b21pY2FsbHkgdGhyb3VnaCBhIG5ldyBkbS1idWZpbyBpbnRlcmZhY2UgKHBhdGNoZXMgMiBh
bmQgMyksIGFuZCB0aGUKY29ycnVwdGlvbiBwb2xpY3kgaXMgbm8gbG9uZ2VyIGludm9rZWQgd2hp
bGUgdGhlIGVyYXN1cmUgbG9va3VwIHdhbGtzIHRoZQpoYXNoIHRyZWUgKHBhdGNoIDQpLiAgUGF0
Y2ggMSBiYWNrcG9ydHMgdGhlIHNodXRkb3duIHdvcmthcm91bmQgdGhhdCBpcwphbHJlYWR5IGlu
IG1haW5saW5lICg0NzkzMGQxMjM2ZDIpIGFuZCBpcyBpbmNsdWRlZCBvbmx5IHNvIHRoYXQgdGhl
IHNlcmllcwpjYW4gYmUgYnVpbHQgYW5kIHRlc3RlZCBvbiBvdXIgNi4xOCBicmFuY2g7IGl0IGlz
IG5vdCBpbnRlbmRlZCBhcyBhCmR1cGxpY2F0ZSB1cHN0cmVhbSBjaGFuZ2UuCgpBcyBiZWZvcmUs
IHdlIGFyZSBub3QgY29tbWl0dGVkIHRvIHRoaXMgYmVpbmcgdGhlIGZpbmFsIGZvcm0uICBJZiB5
b3Ugc2VlIGEKYmV0dGVyIGFwcHJvYWNoLCBvciB3b3VsZCByYXRoZXIgdGFrZSB0aGUgc2VyaWVz
IG92ZXIgYW5kIHJld29yayBpdCwgd2UKd291bGQgbXVjaCBwcmVmZXIgdGhlIGZpeCB0byBjb21l
IGZyb20geW91OiB0aGUgZGV2aWNlcyB0aGF0IHJlcHJvZHVjZQp0aGUgcHJvYmxlbSBhcmUgb24g
b3VyIHNpZGUsIGFuZCB3ZSBhcmUgZ2xhZCB0byB2ZXJpZnkgYW55IGFwcHJvYWNoIHlvdQpwcmVm
ZXIuICBPbiBvdXIgc2lkZSB0aGUgc3RyZXNzIHRlc3Rpbmcgb2YgdGhlIHNlcmllcyBpcyBzdGls
bCBpbgpwcm9ncmVzczsgd2Ugd2lsbCBzaGFyZSB0aGUgcmVzdWx0cyBhcyBzb29uIGFzIGl0IGNv
bXBsZXRlcy4KCldlaWppYW5nIFpob3UK
