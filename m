Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797331742;
	b=xKlaakD4k4OFYSaaAOy5YEz26SkxV62MLg1VoxZsAQTf0QViFkO8BS61Ck5WFxobSzQ+
	 14k4rl+BB/djitc9lCp+bsxAr9VL53/ejrC0oEF04mszPZNhc5fhfR7nSX9AjvR2egihi
	 Yu4qlTOPlcY2dsDp8Dq52caM5pD+3Yyf5ra427HzsMQfUyCj7RbHhQ/NNYPqeopYTLs6g
	 JsXLBEnKDIqazlB1xwXiYL9nc6qPXW2ebyhe7o20HIp/1xM+/eE3+xwnlasigaVyhm5+w
	 YZj+otsFmlaOriRAExVAro11obc65T0OP72Q38SVdZvlInsqP5MMuPJOO/LxqmNj2ag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797331742;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=4ka0BbC+wFfr0YlnKWcYo2aqRXwWt2UC8oI6cXjDUIo=;
	b=h8UPFTmava2lLNObIYr2GDbqamFkZzYdviMRABqoOaaqS9QRJOtUF+jqG+fEqqb7ncly
	 JEV1R7Ak8EJLN04aj+zt5ZI+Vz4UapqCl9TNubYlJVvHdfKCsYtDm2LCtAzIQdaywa/qa
	 PR/+HY67LlFuIF1+MSP19q0BY4kio1ov3wiGv0VTh8zQfActXdNCe0NKoyz9BBRE9IRPx
	 lMegwnaoy5CTDaUO2CvWaKruS6FOuGiXpQqSdhZhUfo+EXWCrYiHVPDeJ9ee5tPNxvN0l
	 YRTeIT9MWuHttb5XSnIpYSOXS/q5gAMIjI3JAcffoxr+xgVB7X/B9KtiusjcaZwMe+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b="jxOt/kNF";
	arc=none smtp.remote-ip=115.124.30.101
Received: from out30-101.freemail.mail.aliyun.com (out30-101.freemail.mail.aliyun.com [115.124.30.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBBC9606A31F
	for <dm-devel@lists.linux.dev>; Tue, 15 Dec 2026 10:49:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CBBC9606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=jxOt/kNF
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1797331738; h=From:To:Subject:Date:Message-Id:MIME-Version;
	bh=4ka0BbC+wFfr0YlnKWcYo2aqRXwWt2UC8oI6cXjDUIo=;
	b=jxOt/kNFsepd7VYiWoZR3QDU+M3t9ZmFJgoAAWfgNdDwRDX8F9UgrX3B1IoHWoszvbkE4LTarudRbs0aXBvfsu8FpjTlA6WTS2WYedFoh5wX8ljpcKAiEyfBURy0n8qVcZzXSRz4DqVE45O9Vk3CnuBdW1RqiHq4Tg3daQ2gZAc=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R461e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037026112;MF=yunye.zhao@linux.alibaba.com;NM=1;PH=DS;RN=4;SR=0;TI=SMTPD_---0XHQ2zN2_1797331737;
Received: from j66c13357.sqa.eu95.tbsite.net(mailfrom:yunye.zhao@linux.alibaba.com fp:SMTPD_---0XHQ2zN2_1797331737 cluster:ay36)
          by smtp.aliyun-inc.com;
          Tue, 15 Dec 2026 18:48:57 +0800
From: Yunye Zhao <yunye.zhao@linux.alibaba.com>
To: stable@vger.kernel.org
Cc: linux-raid@vger.kernel.org,
	dm-devel@lists.linux.dev,
	sashiko-bot@kernel.org
Subject: Re: [PATCH 6.6.y 05/17] md: Don't register sync_thread for reshape directly
Date: Tue, 15 Dec 2026 18:48:57 +0800
Message-Id: <20261215104857.33736-1-yunye.zhao@linux.alibaba.com>
X-Mailer: git-send-email 2.19.1.6.gb485710b
In-Reply-To: <sashiko-outbox-270357@kernel.org>
References: <sashiko-outbox-270357@kernel.org>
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
> Can md_start_sync() race with md_reap_sync_thread() and clear
> MD_RECOVERY_RUNNING / MD_RECOVERY_RESHAPE for a newly queued sync_work?

No. md_reap_sync_thread() is only reached under reconfig_mutex when
RUNNING && DONE && sync_thread are set (via unregister_sync_thread);
md_start_sync() only clears bits on md_register_thread() failure
(sync_thread == NULL). db5e653d7c9f is a refactor, not a prerequisite;
the real one (MD_RECOVERY_DONE) is patch 04.

> Can removing direct sync_thread registration cause raid5d to
> self-deadlock in mddev_suspend() on mid-reshape reassembly?

No. 27a353c026a8 ("RAID5: check_reshape() shouldn't call mddev_suspend"),
present in 6.6, prevents this; reassembly pre-sizes scribble/pool so
resize_chunks() returns without suspending.

Thanks,
Yunye
