Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.111
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797331745;
	b=5N9eR9IsT2mkVNkTf9im5n4l7/h7EYekM/ONs8nZrTxwjaqyBjtBIVXLmQ6y9DyUXlwy
	 hPFaFJRlJvR5GP2DeGVWtq+Wo1PRL8NKWpPPGrth8eam39v8wraVM0iNAH8+pydSEIniq
	 1vewrYF4B/CWdwd4nRJiGVAmAQ2fqBRfBCAjTuNNP7mcn5zjwmaEait7tvRpECCIL8Mzn
	 OOz6cejVW8LzRDBsIwZwATAD9BLsA1GarB/i8ETF4wbi/36scTIPWwkL8Yh5UXIkmWLF8
	 qTEA85lp5eZnX7/1J03V2QbdizA4NFvcoF7Se2PRuoAsb6bSaLDMsVYmRhnce6xpSVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797331745;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=qOHVyBRXjHWi1mOBJdz3EccxQFlimPMcrzxTNcXynkw=;
	b=wB50FgGD105IMv7FZQEM+8Ee9C8MZohywWU6kakLIaVvkLm0bmlzdtLZE4/djfzGC6Iz
	 oUbg657tEp/F2GA2FsaNAUo3JDtClM0C1tAiVK2DFnRglF0mbJrh1JsoVteUXTghmYr8B
	 dPauxpZ+bPz5LQpqrErWuAXp6JFNkolaiCByIRcEwd8FlhyCdw/TM8lo6Z9/zXtXnl7LM
	 73vXX8wAU4GV2ISv+mLDrPjRcqCTvF0XsA+yK+6t29Kr2GFAONsQ2GgNDec8ANZq5KJSU
	 FZzskEbZsB/h+dagAy6vjn4qCeYEMPEn0NECjHg0gA2kazB5czxdsWX/qqy7MQMn/Dw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=NMoOxfVJ;
	arc=none smtp.remote-ip=115.124.30.111
Received: from out30-111.freemail.mail.aliyun.com (out30-111.freemail.mail.aliyun.com [115.124.30.111])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74D33606A324
	for <dm-devel@lists.linux.dev>; Tue, 15 Dec 2026 10:49:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74D33606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=NMoOxfVJ
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1797331742; h=From:To:Subject:Date:Message-Id:MIME-Version;
	bh=qOHVyBRXjHWi1mOBJdz3EccxQFlimPMcrzxTNcXynkw=;
	b=NMoOxfVJo6/L0At3nG1/DTqM6o/GEOqMttvdGKWwwFfSSR8fKD3dRZRIgnAtvEOKVEHbex0s2iUi+E49QfzXGnay0zAN70H2U8YiR+ZCg5Npj7QWq369Rfrvly0jlyXvEI2i6jjb2yOo4tpDoawMAhomdMpxMI0Qjtw7pEDgHW8=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R451e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037033178;MF=yunye.zhao@linux.alibaba.com;NM=1;PH=DS;RN=4;SR=0;TI=SMTPD_---0XHQ5zqJ_1797331741;
Received: from j66c13357.sqa.eu95.tbsite.net(mailfrom:yunye.zhao@linux.alibaba.com fp:SMTPD_---0XHQ5zqJ_1797331741 cluster:ay36)
          by smtp.aliyun-inc.com;
          Tue, 15 Dec 2026 18:49:01 +0800
From: Yunye Zhao <yunye.zhao@linux.alibaba.com>
To: stable@vger.kernel.org
Cc: linux-raid@vger.kernel.org,
	dm-devel@lists.linux.dev,
	sashiko-bot@kernel.org
Subject: Re: [PATCH 6.6.y 17/17] md/raid5: clear bio status after waiting for reshape
Date: Tue, 15 Dec 2026 18:49:01 +0800
Message-Id: <20261215104901.34234-1-yunye.zhao@linux.alibaba.com>
X-Mailer: git-send-email 2.19.1.6.gb485710b
In-Reply-To: <sashiko-outbox-270362@kernel.org>
References: <sashiko-outbox-270362@kernel.org>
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

On Tue, 15 Dec 2026, sashiko-bot@kernel.org wrote:
> Can front_bio be a split bio from chunk_aligned_read(), leaking the
> split and double-submitting the remainder?

No. chunk_aligned_read() is gated on reshape_position == MaxSector, so
it is skipped during reshape; front_bio is the caller's bio here.

> Can unconditionally clearing front_bio->bi_status drop real I/O errors
> on a chained parent bio?

No. bio_chain() is child -> parent; front_bio is the child and errors
propagate child -> parent (__bio_chain_endio). Matches upstream
661102bb87e4's non-split path.

> Can returning false on STRIPE_WAIT_RESHAPE trigger the flush WARN /
> -EIO, or a 100% CPU busy-loop on native md frozen reshape?

The busy-loop is upstream-common (see patch 14). The flush WARN is via
6.6's old md_submit_flush_data(), removed upstream in b75197e86e6d
(v6.12); same upstream-common native-md false-return root cause. This
patch only clears the stale bi_status.

Thanks,
Yunye
