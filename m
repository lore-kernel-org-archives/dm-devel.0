Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=160.30.148.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797788875;
	b=3qLwi0+Z/ZgPWT/sqSkzr6quHtQkzrmQuKtQUEVmLPY9olfZbIff9e78BzKxvdE4wgxR
	 yk2MZvs1AjgvL5TjeRUsHjVgtDcYOllJxtCFvSmjxohZgZ5tJXrgmnXbkMuuYKOP5GC84
	 wh2fs4Z9dGCWj1HQ+sN9ztkJg+KjwdNt4y+cL0gcXixgpatI50L3ezkcP5gDqFcpb4IMf
	 c2Igm7Mxfag9AFlm2K/Fw9qOAQN8kexGw3Ahgd8OgazKRs20l+3Fx0rbr8L+yaxQ5nskW
	 xEwr/r4aXBM+Q3XtxTTHj9Zn+n7lpbRotIJjUwOk6HH72Xc+JXQquHkdxYhrjw3mdmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797788875;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-Zmail-TransId:X-Mailer:Message-ID:In-Reply-To:References:Date:
	 Mime-Version:From:To:Cc:Subject:Content-Type:X-MAIL:X-TLS:
	 X-ENVELOPE-SENDER:X-SOURCE-IP:X-CLEAN:X-Fangmail-Anti-Spam-Filtered:
	 X-Fangmail-MID-QID;
	bh=3vck3j3T6fY4Kv77P3+rbvRyGqelaD4Gz3mJTqxEHD0=;
	b=jK6n//sjbWV8C+XWfew/kQ5ZKjH8Yvq6tT8GwFcUMGX1Fdz+RkMFYw3Loyyp3MuYBox0
	 RB2g/uo8sDgLnvHJnwOuobFphWg0uXEEfcwp4yQDrOrmle7Mc/HP//fgMdwnCaFGNp3EM
	 wtCo8ll6kM7F6qKbSGtheT2LuKdH51q7X4oT6WQKaVPGiqj0CkZ9szQ1Q7LiqV8awIhwh
	 oMq5JU3KMrbmdpkNTorsPlWFmKEIycgBozD3mou2VKsseZ+rBHIcqUjiqUGV42VejBaPj
	 Gh7ujtx7JscG1ZsZ0gftswRrZABEcku4VAkN6DaKXgfphWT8pr/DGTvi+jEoeV+EglA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=zte.com.cn;
	spf=pass smtp.mailfrom=zte.com.cn;
	dkim=pass header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=XOYMPPKh;
	arc=none smtp.remote-ip=160.30.148.35
Received: from mxhk.zte.com.cn (mxhk.zte.com.cn [160.30.148.35])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D94E606A31A
	for <dm-devel@lists.linux.dev>; Sun, 20 Dec 2026 17:47:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D94E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=zte.com.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=zte.com.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=XOYMPPKh
Received: from mse-fl2.zte.com.cn (unknown [10.5.228.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mxhk.zte.com.cn (FangMail) with ESMTPS id 4jspkp35phz8Xrr9;
	Mon, 21 Dec 2026 01:47:46 +0800 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=zte.com.cn;
	s=z202610; t=1797788866;
	bh=m6qlfrjgzLzqSKw8jU43uaGaPPSulYOk5DTqnjkAtUs=;
	h=In-Reply-To:References:Date:From:To:Cc:Subject;
	b=XOYMPPKhKjtqpiIK/ln8GcsoaUnqa/ePT6xQFXiPe8GLmZPyMMj+BqH9h4CaBRn6h
	 xmVBbG94NX8WJN7vu21vQ45PeSlbllbGEniRihlbd6UEAPP+SZP52A3e3/ryU8msdC
	 dyaH13KwPOVp3zNf4ExiyQPxiZfcy360xLvUcY5pxDiGl4B4LYP9hbWxn/Ibm+8WsJ
	 pmg2dAX50gZG6Nf880TxvMYRK8GX9mC0YQcjkJv094SrMxWyAM+SbwPZvatpL3jNsf
	 bayCq7QyU9l2EjJK/at34aAh5urZErYr7v6c+vPeaNm36C+8k2TNouQXUzSAL+Uc5c
	 80hiTzYx5Cdeg==
Received: from xaxapp04.zte.com.cn ([10.99.98.157])
	by mse-fl2.zte.com.cn with SMTP id 6BKHleia059784;
	Mon, 21 Dec 2026 01:47:40 +0800 (+08)
	(envelope-from shao.mingyin@zte.com.cn)
Received: from mapi (xaxapp05[null])
	by mapi (Zmail) with MAPI id mid32;
	Mon, 21 Dec 2026 01:47:44 +0800 (CST)
X-Zmail-TransId: 2afc6b2814c010c-bc6b3
X-Mailer: Zmail v1.0
Message-ID: <20261221014744657XuCg2w6QRisa1tGVMQVqR@zte.com.cn>
In-Reply-To: <20261216200113.GE2008@quark>
References: 2026121618275562926dldI9YZxdvJ5Ovov1it@zte.com.cn,20261216200113.GE2008@quark
Date: Mon, 21 Dec 2026 01:47:44 +0800 (CST)
X-Mailing-List: dm-devel@lists.linux.dev
List-Id: <dm-devel.lists.linux.dev>
List-Post: <mailto:dm-devel@lists.linux.dev>
List-Help: <mailto:dm-devel+help@lists.linux.dev>
List-Subscribe: <mailto:dm-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:dm-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:dm-devel+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
From: <shao.mingyin@zte.com.cn>
To: <ebiggers@kernel.org>
Cc: <dm-devel@lists.linux.dev>, <agk@redhat.com>, <snitzer@kernel.org>,
        <mpatocka@redhat.com>, <bmarzins@redhat.com>,
        <sarthakkukreti@google.com>, <bgeffon@google.com>,
        <stevensd@chromium.org>, <linux-kernel@vger.kernel.org>,
        <linux-doc@vger.kernel.org>
Subject: =?UTF-8?B?UmU6IFtQQVRDSF0gZG0tdmVyaXR5OiBkb2N1bWVudCB0aGUgcGVyLWRldmljZSB2ZXJpZmljYXRpb24gd29ya3F1ZXVl?=
Content-Type: text/plain;
	charset="UTF-8"
X-MAIL:mse-fl2.zte.com.cn 6BKHleia059784
X-TLS: YES
X-ENVELOPE-SENDER: shao.mingyin@zte.com.cn
X-SOURCE-IP: 10.5.228.133 unknown Mon, 21 Dec 2026 01:47:46 +0800
X-CLEAN: YES
X-Fangmail-Anti-Spam-Filtered: true
X-Fangmail-MID-QID: 6B2814C2.000/4jspkp35phz8Xrr9

Hi Eric,

> Will this UAPI committment to specific implementation details prevent
> dm-verity's implementation from being optimized later?

Documenting where each read runs would make it too easy to rely on
today's scheduling decisions. I've narrowed v2 to the scope of
max_active, which cd4c9aae6b42 ("dm-verity: export verify_wq to sysfs")
already exposes. Future optimizations can move more verification off
that queue without changing what the limit means.

I also got the path wrong in v1. The queue name uses the mapped
device's major:minor. In QEMU, dm-0 had device number 254:0, and I saw
both kverityd-254:0-1 and kverityd-254:0-2 during a table reload. The
example now looks up the current paths instead of writing to a fixed ID.

> In fact this new documentation is already misleading, since with
> try_verify_in_tasklet (now the default on Android) small requests are
> verified inline or in softirq context, not in the documented workqueue.
>
> This documentation also conflates the concept of workqueues with the
> kworker / task execution context.  dm-verity also uses system_bh_wq.

With try_verify_in_tasklet, verification can complete inline or via
system_bh_wq in softirq context. Neither counts against the target
queue's max_active. If a required hash block is missing from the
cache, verification falls back to the target queue and the limit
applies there. I've updated the option description to cover this too.

> Also, this documentation misleadingly claims that "hash blocks" are
> being verified, when it's actually data blocks.

I've corrected that to data block verification. It shares the per-CPU
limit on active work items with hash tree prefetch. I've dropped the
claim about worker thread counts.

Thanks,
Shao
