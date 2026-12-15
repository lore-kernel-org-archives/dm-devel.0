Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797331744;
	b=kPMosWItIMcVsguWPjsuRTdzrHeHYkBIvlwFfS99eGkvQTa2MA+lpKjBQC+28UCHbnlm
	 dFpGyocrPzUK+F81f5A8fzmNaaBMks2F0nKcIwJE52iFtyVtWnepAyu3jOvmoGi3eLMfK
	 WpUUwli6kX4z85+fAcmzWqYVDfApms6OMAhw5wHIEY3sB4hGqVUPV5ldaFPpfGc2KKUae
	 ggV5/q1GQYfGUkzI/PyBHIvz6edUX2+En78Gd4rDe2mN0GllLJHykpSD/wFLbuloKUGvI
	 J/A7cq0UHTn4o/XMQAoMrywTkMUdQ5GTlb42RouCioH1klXq8dKPYNkoVplX5jHkbDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797331744;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=bM/6MOWzNrQHGAxVO+SAdJZsQlSOfd3SH+QSCIId5Co=;
	b=RssTjDi8WU7lRVerkc1Rr94Ukzgylsk5IndFK0jf+kQHd69AreYKS2g4flXLri9TjPxQ
	 II1BxjxR1PAvEUW1nR0FszMkGXcdJ48gCSH4k8DX7VK5wbdfiGZ5k+THjyXNpPIvSdDVv
	 XAV5FrwI4Se8ByaHC4QSPQcasQRu3PJZezLl6yX6UA169OPVRFJMYfI13Z2CNoS/qxyYt
	 u7nhKZnDwD1hQV420VqjmZWWuc6jJvjy/DfPKxO93Mw5HL4cWZT92u3rylH4GyNgg9fli
	 QOv6zKkzGHOlhfwkGYLKQoBuY+GPeCWykPwjY3TufSg4esafLHMMCbv+0GdxbC1FgYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=OSw90w1+;
	arc=none smtp.remote-ip=115.124.30.101
Received: from out30-101.freemail.mail.aliyun.com (out30-101.freemail.mail.aliyun.com [115.124.30.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0B41606A685
	for <dm-devel@lists.linux.dev>; Tue, 15 Dec 2026 10:49:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0B41606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=OSw90w1+
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1797331740; h=From:To:Subject:Date:Message-Id:MIME-Version;
	bh=bM/6MOWzNrQHGAxVO+SAdJZsQlSOfd3SH+QSCIId5Co=;
	b=OSw90w1+bz7xr2jaDFq59gnt3h/OIDCOJMsIYRnjQWQokR+TpJdmLGhsvcdjL8RQP2kd3AUYbuoLXUW5ctxj6K9JEkje1l7AUlGVRYn5p1MivT0Opil+l4K7yjvanb6IXdc+x2hk5QZfQbqWbS64/9FBi6ujde4oelmuGx59BdU=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R201e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033071064103;MF=yunye.zhao@linux.alibaba.com;NM=1;PH=DS;RN=4;SR=0;TI=SMTPD_---0XHPvY0e_1797331739;
Received: from j66c13357.sqa.eu95.tbsite.net(mailfrom:yunye.zhao@linux.alibaba.com fp:SMTPD_---0XHPvY0e_1797331739 cluster:ay36)
          by smtp.aliyun-inc.com;
          Tue, 15 Dec 2026 18:48:59 +0800
From: Yunye Zhao <yunye.zhao@linux.alibaba.com>
To: stable@vger.kernel.org
Cc: linux-raid@vger.kernel.org,
	dm-devel@lists.linux.dev,
	sashiko-bot@kernel.org
Subject: Re: [PATCH 6.6.y 12/17] dm-raid456, md/raid456: fix a deadlock for dm-raid456 while io concurrent with reshape
Date: Tue, 15 Dec 2026 18:48:58 +0800
Message-Id: <20261215104858.33955-1-yunye.zhao@linux.alibaba.com>
X-Mailer: git-send-email 2.19.1.6.gb485710b
In-Reply-To: <sashiko-outbox-270358@kernel.org>
References: <sashiko-outbox-270358@kernel.org>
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
> Are the "frozen" and "idle" branches in raid_message() missing a
> return 0?

From patch 10 (cd32b27a66db), unchanged in mainline; see my reply there.

> Can returning false on every false return from raid5_make_request()
> cause spurious EIO on valid writes in 6.6?

No. md_write_start() false is pre-existing 6.6 behavior; a false return
retries (native md) or requeues (dm-raid), never ends the bio with an
error. This patch only adds the STRIPE_WAIT_RESHAPE false return.

Thanks,
Yunye
