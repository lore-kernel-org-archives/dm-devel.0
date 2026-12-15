Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797331743;
	b=wPfkyOQxJpe26KdQpTcwPKjmwPXAU/QkIrTrD4eLb1I3tKXAGoM+MlkdvyFV8aa27AXo
	 KyBq0aR/4HSFksA9PBJiz0HJcGzJCIGWcEHyJhER9lJscc01dYFQLRQTbS14GXLE0ExPU
	 0aSLh4Xqjmu1mFqLGKXng5sap5nWKvGmKJNEnihAM5nZOUccJ4iiACDmAsElC+sFpFPB1
	 JCWZKp0P9GeGdmVEAwRB1ubSjcfRy1C28POVeXcDIxNmfA0e0lM5q08HZtxyL8/cdDhFa
	 bIZAo3VGVMP/8b03yqtVCh6G5ZVog9uJ1ScSm1L1TGMPM+0TTk4urBElju31CJz0K4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797331743;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=4GSq4I88h/PRpdVR2wZ0wCugvpPMtW0f4m3Aq0ONz2I=;
	b=vyunyJRMvFf0Uo50D/xHNxP8LZL8HinHnrsVJc8bHDCN5JIkNQ+h+atic66Xzicjnmkg
	 CiUGoUlCv0ptCJhR9ZMXbR5nIpQ573exdq8CBmqt52YUjWM34XF1cwDmmZKZacwaVxW4m
	 szsArg8Oa6AOzRCNR/IoESFYc3fsCnuUPwhOaPKlmWRL5GERgY0TLGQb7YSlae79dhayc
	 ua8+SRl+6R+YpfHw5agx5mKoyUSRorKoFxgWgHI/xrykMsN4XywpWyf9GJXJDQ2lo80yO
	 bMyGZbzaXJRtyNAj6432TcXE70DE4U5ABLutrb+Ahta706CCg8TkvH3JT+QVJDSQ9Ug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=bHBkGuGG;
	arc=none smtp.remote-ip=115.124.30.101
Received: from out30-101.freemail.mail.aliyun.com (out30-101.freemail.mail.aliyun.com [115.124.30.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FFE4606A324
	for <dm-devel@lists.linux.dev>; Tue, 15 Dec 2026 10:49:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4FFE4606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=bHBkGuGG
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1797331739; h=From:To:Subject:Date:Message-Id:MIME-Version;
	bh=4GSq4I88h/PRpdVR2wZ0wCugvpPMtW0f4m3Aq0ONz2I=;
	b=bHBkGuGGuo+iDU5WMBOV/7+HyopU4daUecBW1h0XWSuSWeFrDa5UwkyTToCuE2DNUtESVFeH4hhCh8YTwrmalYy2A04haUcgdRTB31Ks584+YevsQdiVNSCBY1CYevI3sUHE2EvVkaEyvR4y3KtRJYK/7wRU4TuYuZ8ZQ7oZCEA=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R111e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033040069076;MF=yunye.zhao@linux.alibaba.com;NM=1;PH=DS;RN=4;SR=0;TI=SMTPD_---0XHQ5zow_1797331738;
Received: from j66c13357.sqa.eu95.tbsite.net(mailfrom:yunye.zhao@linux.alibaba.com fp:SMTPD_---0XHQ5zow_1797331738 cluster:ay36)
          by smtp.aliyun-inc.com;
          Tue, 15 Dec 2026 18:48:58 +0800
From: Yunye Zhao <yunye.zhao@linux.alibaba.com>
To: stable@vger.kernel.org
Cc: linux-raid@vger.kernel.org,
	dm-devel@lists.linux.dev,
	sashiko-bot@kernel.org
Subject: Re: [PATCH 6.6.y 10/17] md/dm-raid: don't call md_reap_sync_thread() directly
Date: Tue, 15 Dec 2026 18:48:58 +0800
Message-Id: <20261215104858.33884-1-yunye.zhao@linux.alibaba.com>
X-Mailer: git-send-email 2.19.1.6.gb485710b
In-Reply-To: <sashiko-outbox-270341@kernel.org>
References: <sashiko-outbox-270341@kernel.org>
X-Mailing-List: dm-devel@lists.linux.dev
List-Id: <dm-devel.lists.linux.dev>
List-Post: <mailto:dm-devel@lists.linux.dev>
List-Help: <mailto:dm-devel+help@lists.linux.dev>
List-Subscribe: <mailto:dm-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:dm-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:dm-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Tue, 15 Dec 2026 09:59:28 +0000, sashiko-bot@kernel.org wrote:
> Do the "frozen" and "idle" branches fall through into
> clear_bit(MD_RECOVERY_FROZEN) and the remaining action checks?

Yes. The "frozen"/"idle" branches fall through, clear MD_RECOVERY_FROZEN
and return -EINVAL. This is upstream behavior: cd32b27a66db introduced
this structure and mainline raid_message() is unchanged here, so the
backport reproduces it faithfully. It is an upstream-common issue, not
introduced by this backport.

Thanks,
Yunye
