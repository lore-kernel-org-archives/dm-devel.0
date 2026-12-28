Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=129.152.24.123
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798473487;
	b=16DdRbM6iwF8u0ulm8CMsePsWGPCtvmDMXSTpPwzbVSsEyb9XomEaarQefbxKagdfMfx
	 +lQLjE6uBZ66sp+yjgfhiS2E2idmft6790SNzIlft6vUmYLFevV0T9Vn3hqUfVxzA8efk
	 Pyf0kFd881GMqUD8w2Jd5E5AEHNYflrURe9Y0VjxOyYVtOQGTyd/fwK9sgjy9AOQU3euH
	 RAPgECRizMNRlze7OEJAGiBHn6uocHSKoDejMFqtXknMemCBJDvQ6WKBb6Z6zw9GZEFqM
	 MJGRBpl23yHBD+/xsKEkC03fcBIZ/gsrQAmczQjyLP3yadd4x+Azt0PeUGYSt7wtR+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798473487;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:
	 References:MIME-Version:Content-Type:Message-Id:Date:
	 X-Synology-Spam-Flag:X-Synology-Spam-Status:X-Synology-Auth;
	bh=1N9eSJwSHBWX6TD5Lc/iMb3U9ZV8912NdBa57CzykLU=;
	b=2Y6p9qNZilDyAqqY3BaSNznxAKXUqppiFrjHGzSUjpK3FNVwdG2kAD6Dv55ME4Yx1+vd
	 D2knBxf/snGZBRklXtJjESQz7M7qMFSg/dOc7Egf/3PmCGzHanB2H6syRzwXDZPM9l5SS
	 1ZhHtaWhVW3OxxPLjMKHqRXGGFwLIpNeD0bEnF6aQwqkYZEQkFhiK7KmnSEulxoGbCoXs
	 JO3xe49ASgJfRQqek6QwVSPV6FZA5MC4UJu2bsrc0cUlbLX7JmLeUhvmgu5vj0u3Bg9Ze
	 XG55RX91RWcF0+FB0nXyAY0DPibLblX4he/DCczI/lz7E3JF7RSPPgJj8iyKYvvrShw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=get22.me;
	spf=pass smtp.mailfrom=get22.me;
	dkim=pass header.d=get22.me header.i=@get22.me header.a=rsa-sha256 header.s=cy header.b=nabGg4yQ;
	arc=none smtp.remote-ip=129.152.24.123
Received: from mail.dab.ac (mail.dab.ac [129.152.24.123])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C083606A31F
	for <dm-devel@lists.linux.dev>; Mon, 28 Dec 2026 15:58:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C083606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=get22.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=get22.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=get22.me header.i=@get22.me header.a=rsa-sha256 header.s=cy header.b=nabGg4yQ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=get22.me; s=cy;
	t=1798473478;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=1N9eSJwSHBWX6TD5Lc/iMb3U9ZV8912NdBa57CzykLU=;
	b=nabGg4yQp8sM80zf3m+ZR40JpP933svoVKK+0iyjoNgucyGVWN3hQMn5bZgfTgtP6NYocr
	mnYPKwL1bkBOfcBKm15IptLbr2qRZW38K68JQnETo9mM861Z8lbldP626nhV3quG9XngzX
	DiBjkIGS1iOa3PnOErxOfcXxISJy4+mO/Hs+0Fo0MchxX+Z6SlUO8Fh3aXCXdtVhlc3XR/
	xNJznn1R1UAqet2GGb8HvNwr9ISuYR/bxn5CdsNHUI0mxdinSrN3GasrFzzsetsik0zYQZ
	8iE1of6Wri19bXx2kNRy2nreUAodfzkbANpKLOvT6wxIGDaWaKcr/Gm1UJglfw==
Authentication-Results: mail.cy.dab.ac;
	spf=pass (whitelist);
	dkim=pass (whitelist);
	dmarc=pass (whitelist)
From: Kevin Understreet <kernem@get22.me>
To: Mikulas Patocka <mpatocka@redhat.com>
Cc: "Rafael J. Wysocki" <rafael@kernel.org>, Pavel Machek <pavel@kernel.org>, Askar Safin <safinaskar@gmail.com>, Christoph Hellwig <hch@infradead.org>, linux-pm@vger.kernel.org, dm-devel@lists.linux.dev
Subject: Re: [PATCH 1/2] pm-hibernate: flush disk cache when suspending
In-Reply-To: <c44942f2-cf4d-04c2-908f-d16e2e60aae2@redhat.com>
References: <c44942f2-cf4d-04c2-908f-d16e2e60aae2@redhat.com>
X-Mailing-List: dm-devel@lists.linux.dev
List-Id: <dm-devel.lists.linux.dev>
List-Post: <mailto:dm-devel@lists.linux.dev>
List-Help: <mailto:dm-devel+help@lists.linux.dev>
List-Subscribe: <mailto:dm-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:dm-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:dm-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Message-Id: <4jygwQ2264zPTVSV@mail.cy.dab.ac>
Date: Mon, 28 Dec 2026 17:57:57 +0200 (EET)
X-Synology-Spam-Flag: no
X-Synology-Spam-Status: score=-0.101, required 5, FREEMAIL_ENVRCPT 0, FROM_HAS_DN 0, FROM_EQ_ENVFROM 0, FREEMAIL_CC 0, LOCAL_OUTBOUND 0, TO_MATCH_ENVRCPT_ALL 0, SURBL_MULTI_FAIL 0, MIME_GOOD -0.1, NO_RECEIVED -0.001, RCPT_COUNT_SEVEN 0, RCVD_COUNT_ZERO 0, DBL_BLOCKED_OPENRESOLVER 0, ARC_NA 0, MISSING_XM_UA 0, TO_DN_SOME 0, MIME_TRACE 0, __THREADED 0, __NOT_SPOOFED 0
X-Synology-Auth: pass

Hi Mikulas,

Could you resend this one on its own? It doesn't need 2/2.

I tested it on a79543c10b20 in QEMU, with plain swap on virtio-blk.
Successful resumes:

                                          before   after
normal disk                                3/3     3/3
signature hits disk, rest of cache lost    0/3     3/3
writes after the signature fail            0/3     3/3

The failed runs all reported a successful save.

The last case is because the final swap map page is written after the
signature, and its error is ignored, since fef9c8d28e28 ("PM: hibernate:
flush swap writer after marking").

Kevin
