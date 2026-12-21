Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=183.62.165.209
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797838200;
	b=brPx3adLvKYitL4/qEkTYC2xLkARQyahFOTKRxn2UQn4AyrkpF672vBWcu1Igr13EQ3E
	 yIOBTBRSU/pDdGXd/OSGRYTayWBu6sz8fNxFxoh/kPtZ2BJc3/xvgF87yf2E3kZc3R0Ch
	 i35EEqnOUjp9gwzH9wYxJTWYibPGsl+7lDwGTnjvPq/isjJALLnsHPDLwIB4A46UQn9CM
	 xoXvNhfmudrf1IngjvdnRixB3fPvENMAHhzthC5nojTd0CtLWVkMFjFncsTaDhMZ+Zr/z
	 evmr838LJNBhaOKygAgDCKi4KHNzVdqYcIiQ3yq2RoDsyJ014BhDy0gktgJHPV2wtYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797838200;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-Zmail-TransId:X-Mailer:Message-ID:In-Reply-To:References:Date:
	 Mime-Version:From:To:Cc:Subject:Content-Type:X-MAIL:X-TLS:
	 X-ENVELOPE-SENDER:X-SOURCE-IP:X-CLEAN:X-Fangmail-Anti-Spam-Filtered:
	 X-Fangmail-MID-QID;
	bh=AnXhriAXJUpJ5EzMr1zmPlgEHlClFap+kNZmysPEJyc=;
	b=fPDBNtfYrlJrPBo7wxMMqrNfwiXMdCENxUYFPxita9bimVXYfRF+cOX6qAy32RhEvmDG
	 KskjbpTV4edOJELQkGUvZM9Ivy9zh2V+TwpNoonm+MvRAPwSfVxyyMqSjcH5n4GV/U+mp
	 r2bAQKbE1B4YHM0Z5e/gHyJGu5fj5z8PMtSFoONVAEJAs7VFKA8sv6ZNvwjDLGlvuJDW5
	 Crc1+MSsrr1CQIuR/otcovANejzhzY90e0jJoFSY7C61DX5CRnDaQwPMWHaw1Xz+FPnPY
	 fHLDSyS+bW+YS3mtB7B7rjtc2G8Oip7E7pI6CYlNFNd523znlVqAMARxxWD3C1ByTpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=zte.com.cn;
	spf=pass smtp.mailfrom=zte.com.cn;
	dkim=pass header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=bnCYT6eF;
	arc=none smtp.remote-ip=183.62.165.209
Received: from mxct.zte.com.cn (mxct.zte.com.cn [183.62.165.209])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93146606A333
	for <dm-devel@lists.linux.dev>; Mon, 21 Dec 2026 07:29:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93146606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=zte.com.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=zte.com.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=bnCYT6eF
Received: from mse-fl1.zte.com.cn (unknown [10.5.228.132])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mxct.zte.com.cn (FangMail) with ESMTPS id 4jt8zN27Snz5B1Jy;
	Mon, 21 Dec 2026 15:29:52 +0800 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=zte.com.cn;
	s=z202610; t=1797838192;
	bh=AnXhriAXJUpJ5EzMr1zmPlgEHlClFap+kNZmysPEJyc=;
	h=In-Reply-To:References:Date:From:To:Cc:Subject;
	b=bnCYT6eFGh0SfAB6TWbHCtjykjrxL9qlno0T1n4bFhLs7wK5bPYX8NhRXxt1JIWEI
	 2EHEH/RDyrRKqlJ8ROQGAyLhSxe8jKrxTLrvvB1x7jqVTCNP+A2Q7i87KSPu79KVHW
	 wp0j58M+peJcncybP4syQWiTH3y6VrKZvXCuRdIaS6sPEzWBf0Lh/Qk46bJPUcsS+1
	 ArbLxFQ7Zhra1R6BzGzHBGGKiNkkmr41F5oa9Mxs7HYll6q01P0Xrota7zIw028V+5
	 Ux7TDc08JDyIkFhw5BYmTmeo86t/V3+aV0ZRnCVVqHvJo+F01lW1GuDHzhdA4761Wg
	 bSPd24vr2pJJA==
Received: from xaxapp02.zte.com.cn ([10.88.97.241])
	by mse-fl1.zte.com.cn with SMTP id 6BL7Tjh9087795;
	Mon, 21 Dec 2026 15:29:46 +0800 (+08)
	(envelope-from shao.mingyin@zte.com.cn)
Received: from mapi (xaxapp01[null])
	by mapi (Zmail) with MAPI id mid32;
	Mon, 21 Dec 2026 15:29:48 +0800 (CST)
X-Zmail-TransId: 2af96b28d56cf22-62029
X-Mailer: Zmail v1.0
Message-ID: <20261221152948037OSngdU2JzhOueMoeZFufm@zte.com.cn>
In-Reply-To: <CADR0QSKOZEKXGyd0VWOctEB3C4odEMuZH1HVRp3pT630hB6HDQ@mail.gmail.com>
References: 20261221014744533dQdG6gfVp9dHi8fqFQM-y@zte.com.cn,CADR0QSKOZEKXGyd0VWOctEB3C4odEMuZH1HVRp3pT630hB6HDQ@mail.gmail.com
Date: Mon, 21 Dec 2026 15:29:48 +0800 (CST)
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
To: <sarthakkukreti@google.com>
Cc: <dm-devel@lists.linux.dev>, <agk@redhat.com>, <snitzer@kernel.org>,
        <mpatocka@redhat.com>, <bmarzins@redhat.com>, <ebiggers@kernel.org>,
        <bgeffon@google.com>, <stevensd@chromium.org>,
        <linux-kernel@vger.kernel.org>, <linux-doc@vger.kernel.org>
Subject: =?UTF-8?B?UmU6IFtQQVRDSCB2Ml0gZG0tdmVyaXR5OiBkb2N1bWVudCB0aGUgc2NvcGUgb2YgbWF4X2FjdGl2ZQ==?=
Content-Type: text/plain;
	charset="UTF-8"
X-MAIL:mse-fl1.zte.com.cn 6BL7Tjh9087795
X-TLS: YES
X-ENVELOPE-SENDER: shao.mingyin@zte.com.cn
X-SOURCE-IP: 10.5.228.132 unknown Mon, 21 Dec 2026 15:29:52 +0800
X-CLEAN: YES
X-Fangmail-Anti-Spam-Filtered: true
X-Fangmail-MID-QID: 6B28D570.000/4jt8zN27Snz5B1Jy

Hi Sarthak,

> Thanks for the documentation fix. Slight correction here: verification
> also falls back to verify_wq when it cannot complete without sleeping
> (e.g., error handling/FEC), not only on a hash cache miss.

Agreed. I'll update the option description to say that verification
falls back to the target's workqueue when it cannot complete in that
context, such as on a hash cache miss or when error handling (including
FEC) is needed.

> I agree with Eric: the workqueue tuning specifics should already be
> covered in the workqueue documentation and internal workqueue
> naming/lookup details should not be in the verity documentation
> either. Adding it here just adds more scope for drift if/when
> dm-verity's workqueue usage or WQ_SYSFS tunables change. The same is
> true for dm-verity using dm-bufio and dm-crypt also using WQ_SYSFS.
> Please drop this section and keep just the try_verify_in_tasklet
> update.

Agreed. I'll drop the Workqueue tuning section and send v3 with only
the try_verify_in_tasklet update.

Thanks,
Shao
