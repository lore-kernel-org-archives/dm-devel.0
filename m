Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=160.30.148.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797943159;
	b=R0ZOUrF1rH9h6f38wCDYPnUG61onqVO6QQR0eCgKiZR7LbsYbT78Rehk2ZcRpARCnhGk
	 AT6g8B/kISFVTjMTFqxhIgcQH6Lgv/8OFLkJB03P+1aEjrXdLss7lKFUW0X98817WjDhc
	 gdQNl0AsLqNgALpPkrB8s0fZuJRes298YvlcC1Hyf++hOpAuwcj0FxQc1roceFQTAH0Rz
	 aCaJ8cHPCzphFuy/fseCGIFE37r3cmiUvjhbMYf1CcDjJcaiImiisU2KCE4nvsSzsBM8a
	 ARfbst2sJ1Oy4vo4PZ2LvjpRlmv7ZjVeJdGX9S4Eq5iabpdGZwFIirKAkN0flnodbnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797943159;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-Zmail-TransId:X-Mailer:Message-ID:In-Reply-To:References:Date:
	 Mime-Version:From:To:Cc:Subject:Content-Type:X-MAIL:X-TLS:
	 X-ENVELOPE-SENDER:X-SOURCE-IP:X-CLEAN:X-Fangmail-Anti-Spam-Filtered:
	 X-Fangmail-MID-QID;
	bh=VX677n7E6dThul1CXT69NKbvwvlrjoqzO7MemSXv+5o=;
	b=fD7C9xeVQZSpF2a94h3lnvn4tr9ozEonDbFzDP3rHJgMl+QZR6r1SyVBt+LUsgyJcInu
	 goprAgSj7AAy1doKIkzkVU29jyaDEiv1Cj1I5JnNeBi3gErZQtMsayYw933DkXDqpQogj
	 LlaVhaY0P5MqYcbyT2AikC/0k38jq+f1WalRVFm52JBF7X/UmKWcYIWKD/e61jTyFV2bH
	 OLHc1JAiYJM5b/ieMWnpqwnYBTujqKmikf12ZooLE/58bPSnmMP0yagoHf+LjDWs24Gu1
	 jxXgHiCuEvvoSyyI6Xhf9sl23+Ng7GAT+Arho9OPcOJZYbtDzhziU5lnI5DLscVubww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=zte.com.cn;
	spf=pass smtp.mailfrom=zte.com.cn;
	dkim=pass header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=eo9FfFLh;
	arc=none smtp.remote-ip=160.30.148.35
Received: from mxhk.zte.com.cn (mxhk.zte.com.cn [160.30.148.35])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5BEC606A31A
	for <dm-devel@lists.linux.dev>; Tue, 22 Dec 2026 12:39:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5BEC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=zte.com.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=zte.com.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=eo9FfFLh
Received: from mse-fl2.zte.com.cn (unknown [10.5.228.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mxhk.zte.com.cn (FangMail) with ESMTPS id 4jtvnv48QMz8Xrrf;
	Tue, 22 Dec 2026 20:39:15 +0800 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=zte.com.cn;
	s=z202610; t=1797943155;
	bh=i7lPmRSmB9Sf10vrXIwclyIXM/uMNWfdOwhDtNKZAwk=;
	h=In-Reply-To:References:Date:From:To:Cc:Subject;
	b=eo9FfFLhbkWZiPiMMjT+27PUnJkXIhpM3C58aHWK8ai3gSGDSMIvYJVyg6FPlSb9U
	 ZbDeqQ2hysNeCFcqWUaPuBEM1eITFPutqH2gIkDLpbW2YRFCFN+oHumYrXEtvJ1U3a
	 MU/qTLN5uv1D+luBjJT2KBPAuK/D+ey3XCyncp5wA5HlTbEgn3GLYgJHA6oRTJg3/Q
	 pPtchETrlxJ3DZo+2AxrYuovpJ8hb8oLOY7HQMxl49LSB7/4HQXwxth0+I1/Wr9zRk
	 GGxU2srAQdIAwTD2tO9FkjtUfbo5bc5KIYl3IVyl6nARLf0iLI0a8kgpGJbsFvB0lq
	 wBu3LwAwi3Evw==
Received: from xaxapp05.zte.com.cn ([10.99.98.109])
	by mse-fl2.zte.com.cn with SMTP id 6BMCd7hr000478;
	Tue, 22 Dec 2026 20:39:08 +0800 (+08)
	(envelope-from shao.mingyin@zte.com.cn)
Received: from mapi (xaxapp02[null])
	by mapi (Zmail) with MAPI id mid32;
	Tue, 22 Dec 2026 20:39:10 +0800 (CST)
X-Zmail-TransId: 2afa6b2a6f6e8e9-c0f9a
X-Mailer: Zmail v1.0
Message-ID: <20261222203910808SvB3CF6hoYilIrsJhun76@zte.com.cn>
In-Reply-To: <20261221192101.GB16085@google.com>
References: 202612212207010903d2ABOnVkftzTuVXaOtFR@zte.com.cn,20261221192101.GB16085@google.com
Date: Tue, 22 Dec 2026 20:39:10 +0800 (CST)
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
Subject: =?UTF-8?B?UmU6IFtQQVRDSCB2M10gZG0tdmVyaXR5OiBjbGFyaWZ5IHRyeV92ZXJpZnlfaW5fdGFza2xldCBkZXNjcmlwdGlvbg==?=
Content-Type: text/plain;
	charset="UTF-8"
X-MAIL:mse-fl2.zte.com.cn 6BMCd7hr000478
X-TLS: YES
X-ENVELOPE-SENDER: shao.mingyin@zte.com.cn
X-SOURCE-IP: 10.5.228.133 unknown Tue, 22 Dec 2026 20:39:15 +0800
X-CLEAN: YES
X-Fangmail-Anti-Spam-Filtered: true
X-Fangmail-MID-QID: 6B2A6F73.000/4jtvnv48QMz8Xrrf

Hi Eric,

Thank you for the detailed review. I have prepared the next version of
the patch.

> Maybe "on a kworker" instead of "on the target's workqueue".  The latter
> conflates the concept of workqueues (which includes the BH workqueue)
> with the kworker execution context, and it commits to a one-to-one
> mapping between targets and workqueues (which could change in the
> future).

Agreed. I'll use "on a kworker" instead of "on the target's workqueue".

> The new wording also isn't clear whether the described behavior is with
> the option or without the option.  The first sentence should either
> continue to use the imperative tense ("For I/O within the size limit for
> its priority class, try to verify ..."), or it should have the option as
> the subject of the sentence ("For I/O within the size limit for its
> priority class, this option causes dm-verity to try to verify ...").

Agreed. I'll make the option the subject of the first sentence and say
that this option causes dm-verity to try to verify the data blocks inline
at I/O completion or in softirq context.

> Note that inline verification is also intentionally conditional
> !need_resched(), i.e. it isn't done if the scheduler wants to switch
> away from current.  The proposal still misleadingly implies that "If
> verification cannot complete without sleeping" is the only condition.

Agreed. I'll replace that condition with a general fallback statement
and keep the examples without implying that they are the only
conditions.

> There are likely to be some other conditions in the future too, as we
> work to find the optimal conditions for it.
> https://lore.kernel.org/linux-block/20261214022608.72385-5-ebiggers@kernel.org/
> for example adds inline verification for blk-crypto-fallback decryption
> with slightly different conditions.  The conditions it uses are likely a
> bit better than what dm-verity uses and should be adopted there too.
>
> So please try to avoid over-documenting implementation details, as they
> can and will change in the future.

Agreed. I'll keep the option description high-level and avoid listing
the conditions or other implementation details. Changing the conditions
would be a separate change, so I'll leave that out of this documentation
patch.

Thanks,
Shao
