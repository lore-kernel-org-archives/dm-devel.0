Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797331745;
	b=kTglKPsbOb4sOrUGg0pN8JIblJYfrpv1YcCA5J0EQ0MuUrl7HZXzOrV6+KcRgyS/cTXu
	 fXvfqztjQLGgskdzvzSX5LzNpACS01vwewEdvKTPWr7Wtn6LPSXZAzx8KLNFTc7ELEWyi
	 /HM7WVO9kVCnK2M9xxZVTtPtNmirOBVw9uhaONr4V1t8t6z6KD0tkhi3Mv8E7d/lllvTv
	 0XUmB8YK05Ao7sHYyj6v3RsBBO+rjMFiheFQk8RQu0girn9RoHF4Od14PPV4v9mzXFtc7
	 KK2FZPk21oC0ZDgLRJ06dnDCCc94uucnaMjR4lD52ANm6vUmdM20nXKPE0lnanVhsPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797331745;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=+/HLdtUC1QNivIKTS1gz9MwsWpM7JfrOSwxTkjERZEs=;
	b=q1z2TUQ5KuqMin2/4S3zKaFGURfGiBdBdevwc1ZRo7w20j1N+78vLwBZfMAaOkplOI/C
	 lbbUTRqpX2Jb17Xt6ppy/M1IFp2Ms1rhgJ24xfcHfgjpw9uRW5+aq4PX6FmWDDNP0HUnt
	 1BqcGq9x5wilIHc4kielICbQPabUCHOkDXnLUuSzH/gT7avYnMYtTa3R8yt3CFyEJ4499
	 wERdC/jU5fJK6pr71Jrg2TNF50MK7coABWzoeKSct4nbOPRmvQzzJMYTrl68rIftvhiBM
	 CEUd/Y9Q7m6lrf3BM2bTKNDH3K4akYur8rR2f/3IJIv+VxikFLBFRExX2xbTRZRcelg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=H9ioFnUc;
	arc=none smtp.remote-ip=115.124.30.131
Received: from out30-131.freemail.mail.aliyun.com (out30-131.freemail.mail.aliyun.com [115.124.30.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EDA5606A32E
	for <dm-devel@lists.linux.dev>; Tue, 15 Dec 2026 10:49:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5EDA5606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=H9ioFnUc
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1797331740; h=From:To:Subject:Date:Message-Id:MIME-Version;
	bh=+/HLdtUC1QNivIKTS1gz9MwsWpM7JfrOSwxTkjERZEs=;
	b=H9ioFnUcp4pGiXHATpM5YzhNqgPYHIUwkwaTqrlMFGGX2PFywYDXzdDIpLtH2+BwbwAoqHoQX3iIPY5dccD5WcsV6O7+4tx6FjVKUjvAeflqvRS9H3c81bhxMUQYy7nzRNQ0u6Px4E4eAG0LF4RE91yfMEuGnfpTGX+IIfmjRYY=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R201e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037026112;MF=yunye.zhao@linux.alibaba.com;NM=1;PH=DS;RN=4;SR=0;TI=SMTPD_---0XHQ5zpk_1797331739;
Received: from j66c13357.sqa.eu95.tbsite.net(mailfrom:yunye.zhao@linux.alibaba.com fp:SMTPD_---0XHQ5zpk_1797331739 cluster:ay36)
          by smtp.aliyun-inc.com;
          Tue, 15 Dec 2026 18:49:00 +0800
From: Yunye Zhao <yunye.zhao@linux.alibaba.com>
To: stable@vger.kernel.org
Cc: linux-raid@vger.kernel.org,
	dm-devel@lists.linux.dev,
	sashiko-bot@kernel.org
Subject: Re: [PATCH 6.6.y 13/17] dm-raid: Fix WARN_ON_ONCE check for sync_thread in raid_resume
Date: Tue, 15 Dec 2026 18:48:59 +0800
Message-Id: <20261215104859.34033-1-yunye.zhao@linux.alibaba.com>
X-Mailer: git-send-email 2.19.1.6.gb485710b
In-Reply-To: <sashiko-outbox-270344@kernel.org>
References: <sashiko-outbox-270344@kernel.org>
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

On Tue, 15 Dec 2026 10:00:18 +0000, sashiko-bot@kernel.org wrote:
> Does raid_message() fall through after handling the "frozen" and
> "idle" messages instead of returning 0?

That is from patch 10 (cd32b27a66db), not this patch, and is unchanged in
mainline. See my reply on patch 10.

Thanks,
Yunye
