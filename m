Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.132
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797331742;
	b=E0s0qaVogfsd0aZyJdn342tLySzmqCw/aVeAOYwrB0ElcF/Zm/Pen9If2e3uMlFj3uSZ
	 6s8GA1vj5F5FRWM7ma6xewYygPni5+ACHrCU8hbjTmtOP0QXdKucnbyciHi0ZHwfC15qz
	 5aJsI439L/EZfQgXPp929UJ4fzAsT0eki1X0Y9oadwHaPHhifcCiVD1AHthNsGQUeEQXm
	 Hn915F/AG7VhgppKVtg8E9IEG0FZ8b3THZoWUhWhOA8TYc/HXtUKrtSqNTYUNXg8eJpan
	 u2DABj3UUlkAIc5y0SNwgL0OQkn4I4qDFMT1cVGZo9/sD2ek8ugCYJrwmFvrYQwoR6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797331742;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Zbxl6vD0Y2pfU5mikPhsFR/p0nFYTIcXEWlerElNFTA=;
	b=mducW+HAR+38MVEJW30/PynMHxnUugaWUi5Xs4gHunlECDIDWYwRu/tMbnZ9LCq7iu6V
	 4SphV+NzeuLpaa6iUdvm/FHUbjgcEKq02rjRb/YMaTlLT1REmlro5NMCytIQglgK+vksl
	 wkxgg544xEkHpby8f4Wp+ii2fKkkcegnUQ8fbzFUGiRrRIqM8O0HmvxaXntwuCaI1Ieh7
	 jni+6yku4rWmLjpf/VGKGwI4f8X+4dheu1TaNwsyQX6IqBNQLb1h4st9WrIcki8WqVFbZ
	 /rHsFXy/xr5r6FwLKs9MbnelZdraYemrfRRb73aIZLZ6rpKP5a0PFfQANSFHlnYEQpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=YZUD65d9;
	arc=none smtp.remote-ip=115.124.30.132
Received: from out30-132.freemail.mail.aliyun.com (out30-132.freemail.mail.aliyun.com [115.124.30.132])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E652606A322
	for <dm-devel@lists.linux.dev>; Tue, 15 Dec 2026 10:49:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E652606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=YZUD65d9
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1797331737; h=From:To:Subject:Date:Message-Id:MIME-Version;
	bh=Zbxl6vD0Y2pfU5mikPhsFR/p0nFYTIcXEWlerElNFTA=;
	b=YZUD65d9l4FmeBhQNUYfKoKvxzSQt0zYlwWZ2opoOYxT7oaWu1LHRZ4PskWaZ3CZO1fvFbDsOuhH/X60TObAd+y517JsiAP+Wi5mcvs470Q28PW7RuW6EF5gOPh7/HJIdqMVkOpUfdxcCueRs9wIXOPJCuGl8IFDBYd/S44mgeI=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R131e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033040069076;MF=yunye.zhao@linux.alibaba.com;NM=1;PH=DS;RN=4;SR=0;TI=SMTPD_---0XHQ2zMg_1797331736;
Received: from j66c13357.sqa.eu95.tbsite.net(mailfrom:yunye.zhao@linux.alibaba.com fp:SMTPD_---0XHQ2zMg_1797331736 cluster:ay36)
          by smtp.aliyun-inc.com;
          Tue, 15 Dec 2026 18:48:56 +0800
From: Yunye Zhao <yunye.zhao@linux.alibaba.com>
To: stable@vger.kernel.org
Cc: linux-raid@vger.kernel.org,
	dm-devel@lists.linux.dev,
	sashiko-bot@kernel.org
Subject: Re: [PATCH 6.6.y 01/17] md: cleanup pers->prepare_suspend()
Date: Tue, 15 Dec 2026 18:48:56 +0800
Message-Id: <20261215104856.33557-1-yunye.zhao@linux.alibaba.com>
X-Mailer: git-send-email 2.19.1.6.gb485710b
In-Reply-To: <sashiko-outbox-270346@kernel.org>
References: <sashiko-outbox-270346@kernel.org>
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

On Tue, 15 Dec 2026 10:02:05 +0000, sashiko-bot@kernel.org wrote:
> Does removing pers->prepare_suspend() here reintroduce the suspend
> deadlock from 868bba54a3bc?

Yes, intentionally. 6.6 lacks the suspend-API rewrite (4717c0287522)
that upstream had before removing this; patch 14 restores the protection
in both mddev_suspend() and __mddev_suspend(). Documented in the cover
letter and the backport note.

Thanks,
Yunye
