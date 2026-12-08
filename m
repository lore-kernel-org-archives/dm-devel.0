Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796740739;
	b=308bqPwjLnuk5KB3Izd162RXAf6V5gYnnK4LLi6mJP6Y7Bm3w+sbPuerv5BViEOfKaF9
	 NiBoeefxFViahdmnMRxCaaAvvGB/UgkqV3yQwURnlXx9r1aspn8TTKJl9KaY5oQ8icwka
	 Goo/Wonwfw2oF/5jFMVRx3Z3l9a0VGLA+Q+80rohScHb6X0P14JJQnwtzkc4Ii9NGv1Hz
	 ZdOa8tcOzufpFpiBaWOK+xclRknrZdnSiWu97j66fUQ7legmna5WZlxriAfSThVbLLeVt
	 YR0QELJliaayQAAPaIN6rWA6SgfejefGi7w7v3gN6IgCiOhOYyWjx8QyrsfgTNLcGQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796740739;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:
	 X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=w5LEDg7f12hl6rGLJGsLuKaf+HbTpkbGVx0Y7+mcHu0=;
	b=bdaNPS5zzo6qFB+h06SvzC1nU7puOIloiCjqXnWYNVvIB/PmtG0TeBAqx3WZ3SclAXtS
	 XGRd146YZiuQarv25E6Jt36y3IWWYNvmb9EPCOHb5Jx6TW29Z04WK5WYUd/qWszyU7Iep
	 9tTnog0yrDaG+eK5dYBoZ/lfCC8tIkM8zDI1iZBVY6L4NNAzejIzqjFSf79UVDO+bMxNB
	 wPrVFiiQynG0AVW1obXqRZxM3uyCctnbwly0WtRCyEErRj8mxi5N3BsyhecZrPlCCrrmO
	 EQfEGIK88HL9qmKnTleiqTKDtMKJiC6/LIgzlRzQQZGKTI3p/KRAjbWmv9ULBbKnFtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=DNiPc2JW;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4489B606A33F
	for <dm-devel@lists.linux.dev>; Tue,  8 Dec 2026 14:38:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4489B606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=DNiPc2JW
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bbcb9bccf6so6491665e9.1
        for <dm-devel@lists.linux.dev>; Tue, 08 Dec 2026 06:38:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796740738; x=1797345538; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=w5LEDg7f12hl6rGLJGsLuKaf+HbTpkbGVx0Y7+mcHu0=;
        b=DNiPc2JWWaTBNpSeR0XbG52EvMoSFPG3HCYevkI0Cl4hiM/1IVqxjsTzBOG6TQ8Cbk
         qDP/hONCAfjf5ALASc5Qs8SRjqsKbK3qAoQzHMhyEyBTzGLKJEv+Eq5QuZ66+zlIvzL+
         UGTiHy4RsnP+bvu9vqOxpCEjrCfRrtmrx3+FIh6+2VjfCWp3HiZnaf2AVYBy89lMOaLB
         FOy+sJ64QFoX7oZCUuQ2JfCc47sqN3edh+FPfeROG4YyFIudJO41l6wFzfc1Nfv6eYB1
         G+9AWVdmsq+0c6IOLOdXNF0spDqHyNEbCdR+QZ983wUnVEh5/jkqni8xU4DacvzADJ66
         +2jQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796740738; x=1797345538;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=w5LEDg7f12hl6rGLJGsLuKaf+HbTpkbGVx0Y7+mcHu0=;
        b=AYYwSV78zpvQ/6aQpG2+nDZBRlGL7Z5HdzFGMU0QLJ6DIoFdvDLVaQjoxjU871wezF
         bwAmZ5uKUAUt25FVM+yzbnYJy38sOEEfhh9LTv9o0MMvoV781JarjuHTjL3vHhK2eEfQ
         ix83N9RALdVxcH7NwiyYDSp+jhS3DTPyQtxJCHbLrMdp5a/NgMwSU2e9Im+z+FPvUKL0
         nAfWK3VAuICbjilSW+vPhGZP3aOrJUQkAyd3Q9lvLhF1n1tKi8ygCLF2tXwPID5Iqpji
         pueWhp7bRyh5rUnO4ondMGBj+2X9d330WHVU1fJy0X4toCIyk7M31bbTKP1j8f7wNeSA
         8+qQ==
X-Gm-Message-State: APuU4Z/WEQtvLhw+Xfkn9ZL4TWRElKdSbWF0XdBL+KngXWVyCyG3808H
	bT2OnbY3DwwwEuBpRharsXASe+EwVy8kl4JjsN1dzbElC3HGx9CiLc+jAXrFE9nbverDdras0jQ
	b24JkHig=
X-Gm-Gg: AZFdTZdRHkEX3Q3Bw0f9kTC+AilmaF93kBVKc8qaCRNXlpojq3qRA74Ityg1phasXj0
	JuHpmcDYi2fEJ4xkq7q8PBixFefSN63w+4j6/PKZgKLwUtVglo7+oaVF0DRWxjNNJ5q0eEbCSP7
	+vqt6ulo/wKBK+bljlDEEK+d1Vi+rPbrr3DM3W3bKIoBx2lWBOVI4kbTMxWy5OoutyHgFJoDPj5
	QHwaQdZXd6eTfiFxBlzaiF5hE60SnAOxfsyuHS2lKf8zqbuTUNhBt9nnZR6fRpHqBHo+Y3nNZYe
	4Itzg9UaDYTQItglc9IGfWnmnJWfCcY4kvqsvXWUqqVjR1YWBPRIFJcxA8Fhst1DJZt5zb0qvSv
	YO5rmQkLJ7SW+PVvh5N2RRPu+ybeszihBol1Svp9Pfzqaj3tloq5+/NLicd/8nXqEdiT7FMeuXx
	7JFmDEBTSFOjmHngg4Vn2JpZ9v9fGemvLFPebtatlTgOaEug5ZZI3kE8vfLqgYhbqfTpK41Jwxn
	SFOzW5BxNRjgkxIaK/zQpEcqXNTOG+8dQltV8dwNbJLm55YgWuoB4LpbhiWeO0ODcWolQXcI1SS
	pWIXtJ1EcGgYl22QO7RypFLB/2dwk994V3/eheEVpy4FDV4Hlv0M3XyLtEhdQsM+p3icd71FNlj
	MfN0Y1jjgESgL9jV5NQ==
X-Received: by 2002:a05:600c:4e02:b0:4bb:9457:3c93 with SMTP id 5b1f17b1804b1-4bc06ba034cmr63614325e9.2.1796740737567;
        Tue, 08 Dec 2026 06:38:57 -0800 (PST)
Received: from localhost (p200300de37172700e7f885d729fa4be7.dip0.t-ipconnect.de. [2003:de:3717:2700:e7f8:85d7:29fa:4be7])
        by smtp.gmail.com with UTF8SMTPSA id 5b1f17b1804b1-4bc06c51f77sm134261055e9.12.2026.12.08.06.38.57
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 06:38:57 -0800 (PST)
From: Martin Wilck <martin.wilck@suse.com>
X-Google-Original-From: Martin Wilck <mwilck@suse.com>
To: Christophe Varoqui <christophe.varoqui@opensvc.com>,
	Benjamin Marzinski <bmarzins@redhat.com>
Cc: dm-devel@lists.linux.dev,
	Martin Wilck <mwilck@suse.com>
Subject: [PATCH v3 0/3] multipath-tools: unmangle WWIDs if necessary
Date: Tue,  8 Dec 2026 15:13:03 +0100
Message-ID: <20261208141307.224909-1-mwilck@suse.com>
X-Mailer: git-send-email 2.56.1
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

Recent changes in sg3_utils have changed the way certain WWIDs are presented to
the system. This may lead to maps not being set up or even being destroyed
or removed. Fix this by "unmangling" the WWIDs similar to libdevmapper.

The main part of this series is patch 2/3, it's commit message contains
detailed information. Patch 3 adds tests for the unmangling functionality.

Patch 1 is a small prerequisite.

Comments and questions welcome!
Martin

---
Changes v2 -> v3:

* Patch 02: fix two issues suggested by Ben Marzinski; print warnings
  about characters with bit 7 set only on verbosity level 4
* Patch 03: add one more test showing that the unmangling algorithm
  does not depend on the order of unicode chars and \xHH sequences
  in the WWID. Kept Ben's Reviewed-by: in this patch.

Changes v1 -> v2:

* Patch 02: several fixes suggested by Ben Marzinski
* Patch 04: dropped, it would risk being killed by SIGBUS if multipath
  would truncate the wwids file while multipathd had it mapped.

Martin Wilck (3):
  libmultipath: constify functions in wwid.c
  libmultipath: unmangle WWIDs if necessary
  multipath-tools tests: add test for WWID unmangling

 libmultipath/discovery.c | 105 ++++++++++-
 libmultipath/discovery.h |   1 +
 libmultipath/wwids.c     |  19 +-
 libmultipath/wwids.h     |   6 +-
 tests/Makefile           |   5 +-
 tests/cmocka-compat.h    |   1 +
 tests/wwid-unmangle.c    | 386 +++++++++++++++++++++++++++++++++++++++
 7 files changed, 503 insertions(+), 20 deletions(-)
 create mode 100644 tests/wwid-unmangle.c

-- 
2.56.1

