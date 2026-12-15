Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.111
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797328067;
	b=tu/YCKtS00nUjhJNd/qXDjKD5rvRRKk3LAkTx5newBuLU0A1bhV7UCcZbIkrbMQvSp5+
	 ncPtAp+jA3nqX8gmIGNNdUO/z7Szq/WrY++S1cEEduyVZ0gf2UWeqm0hsY8Demzsh8Qse
	 k0AuKR2TcMEcrfitPscsEjIWpuOt82viuNRji2dWCwaC+ne59j3dmaJEuXrjZZASNswed
	 f/f0AcOewWmx7hIUGLuUSzA/AbzsUDX4ZmkoUVuaXf8tsaY83G112nbc1loSrTvhbDiPH
	 TPEQ+dBbZoydfqTvO8sENxcDWd48y/mu1CHxnoF3y/uSrxVfqhHP6uHbh68kchQrktA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797328067;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=2juiCvGyPk2CzV3EQ0zIl42AueeldyseNgy1Xlrhi6s=;
	b=nMLmGxoEe8XZEPb8Rta+x+YFDBjafeEi6W5i/KKY7m2ACFPT8hUVNN7eHAfejB2nNnR7
	 2J7lAGBCVy8oIIEQj+Fbtn2lEs9ekNplIZ7KdItF5uPIxm+Iph2XYqwqHy74HGutXIw6j
	 G0N+Dx68APisd5biUtCQud7Z+b62+TrAb0QEU4OqSuCXK6vJaylsWsehyGAd+kHYPzBCv
	 viGpTwzFsZsiXkf3eVtWQjcAmuvuQfwXLKE0X3hnyLzpqwgvNj8eQoOhFeiYHInHO0Zpd
	 BQ6BnTi3W6lCtRBmEFZA1X6L4rguhoJGmw1+83ZLQDZtCjcNRUgQmvQDbQzQtozDwug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=VBvnulQJ;
	arc=none smtp.remote-ip=115.124.30.111
Received: from out30-111.freemail.mail.aliyun.com (out30-111.freemail.mail.aliyun.com [115.124.30.111])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09B7A606A339
	for <dm-devel@lists.linux.dev>; Tue, 15 Dec 2026 09:47:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09B7A606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=VBvnulQJ
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1797328059; h=From:To:Subject:Date:Message-Id:MIME-Version;
	bh=2juiCvGyPk2CzV3EQ0zIl42AueeldyseNgy1Xlrhi6s=;
	b=VBvnulQJGFqX+Da/OopqWfOX/uuUJYYOQDLik0IVXaRSOrHxfnwN0Wk/0uEqpcptgauAfMyLFXnZpXAzYPwocvvUNGjdRXVbbhQ1p13PgGwqbH/XIeYmgH0nV5adPFIrrxbU2Ja2NIbfcTO5J4+5NSWxOR5m/NMO/EXBNmhJbTU=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R171e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033065142238;MF=yunye.zhao@linux.alibaba.com;NM=1;PH=DS;RN=14;SR=0;TI=SMTPD_---0XHPZNLM_1797328057;
Received: from j66c13357.sqa.eu95.tbsite.net(mailfrom:yunye.zhao@linux.alibaba.com fp:SMTPD_---0XHPZNLM_1797328057 cluster:ay36)
          by smtp.aliyun-inc.com;
          Tue, 15 Dec 2026 17:47:37 +0800
From: Yunye Zhao <yunye.zhao@linux.alibaba.com>
To: stable@vger.kernel.org
Cc: Song Liu <song@kernel.org>,
	Yu Kuai <yukuai@fygo.io>,
	Yu Kuai <yukuai@fnnas.com>,
	Xiao Ni <xiao@kernel.org>,
	Li Nan <magiclinan@didiglobal.com>,
	Mikulas Patocka <mpatocka@redhat.com>,
	Mike Snitzer <snitzer@kernel.org>,
	Alasdair Kergon <agk@redhat.com>,
	Benjamin Marzinski <bmarzins@redhat.com>,
	joseph.qi@linux.alibaba.com,
	linux-raid@vger.kernel.org,
	dm-devel@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH 6.6.y 00/17] md/dm-raid: fix reshape/suspend regressions
Date: Tue, 15 Dec 2026 17:47:20 +0800
Message-Id: <20261215094737.97638-1-yunye.zhao@linux.alibaba.com>
X-Mailer: git-send-email 2.19.1.6.gb485710b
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

6.6.y picked up the md sync-thread and suspend/resume reworks on
2026-10-21 as stable dependencies (a17d1bca5aba, 2284eab166f2,
2ad6c244d65a, 863b9b7be824). These bring the dm-raid456 reshape IO hang
and the related suspend/stop deadlocks that upstream fixed in a series
tagged "Cc: stable # v6.7+". 6.6.y was skipped then for lack of the
prerequisites; now that they are present, backport the fixes.

17 patches in upstream order: the fix series plus the 2026 follow-ups
(suspend wakeup, UAF, dm requeue, stale bi_status). 6.6 adaptations are
noted per patch; patch 17 takes only the bi_status clearing from the
llbitmap feature commit 661102bb87e4, as 6.6 has no bio split
infrastructure.

Tested on 6.6.165 + this series vs vanilla 6.6.165 (QEMU, KASAN,
LVM2 2.03.31): shell/lvconvert-raid-reshape.sh hangs on baseline and
passes with the series; a freeze-reshape + cross-position IO probe fails
with -ENOMEM without patch 17 and completes with it; the
STRIPE_WAIT_RESHAPE path is exercised with no KASAN reports.

Thanks,
Yunye

Benjamin Marzinski (3):
  dm-raid: Fix WARN_ON_ONCE check for sync_thread in raid_resume
  md/raid5: Fix UAF on IO across the reshape position
  dm-raid: only requeue bios when dm is suspending

Yu Kuai (13):
  md: cleanup pers->prepare_suspend()
  md: Don't ignore suspended array in md_check_recovery()
  md: Don't ignore read-only array in md_check_recovery()
  md: Make sure md_do_sync() will set MD_RECOVERY_DONE
  md: Don't register sync_thread for reshape directly
  md: don't clear MD_RECOVERY_FROZEN for new dm-raid until resume
  md: export helpers to stop sync_thread
  md: add a new helper reshape_interrupted()
  dm-raid: really frozen sync_thread during suspend
  md/dm-raid: don't call md_reap_sync_thread() directly
  dm-raid: add a new helper prepare_suspend() in md_personality
  dm-raid456, md/raid456: fix a deadlock for dm-raid456 while io
    concurrent with reshape
  md: wake raid456 reshape waiters before suspend

Yunye Zhao (1):
  md/raid5: clear bio status after waiting for reshape

 drivers/md/dm-raid.c |  98 +++++++++++++++++++++++++-------
 drivers/md/md.c      | 130 +++++++++++++++++++++++++++++++++----------
 drivers/md/md.h      |  34 ++++++++++-
 drivers/md/raid10.c  |  16 +-----
 drivers/md/raid5.c   |  92 +++++++++++-------------------
 5 files changed, 244 insertions(+), 126 deletions(-)

-- 
2.19.1.6.gb485710b

