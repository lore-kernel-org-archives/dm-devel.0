Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797606829;
	b=kZBQEGj+MITWYejZ+W/n0VFa1MI9twIezM80UnPtao7eFIAaQg7dmxgTDBoa3GnvRfLc
	 4DyBno41Tqkm9iLHri99+b3Aj8Rl2xt9SrkUFbmTqXfQpxV+ZYXWwK5SE042s0xDP4JH9
	 BqaTYyoNGxGC2401gvOKnfGoY7LPcN9g+/GO5ZoX0hrLYamdZFiW6I6upR2Tn5rX30SEA
	 zSobyMuy83jQmAErMdQyE+vZ0pxIYYyW2BnO83NI39zbQknuGJ7hQRmjpvESrDh2x9UbP
	 bqYxLrun5d/N6wqAY5PFWIqwPmfBlG+f2Mg5VE4qnCG7RyzRYp+FgMIYS81GetoRlvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797606829;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:X-Patchwork-Bot:Content-Transfer-Encoding;
	bh=oXGQVXNJ9yXAbVFThIJEXBdtG7x6wfLKmvH+bcNcT+Q=;
	b=bz5WBatne3NMkWCVw2ch3fc9ETagHYh4g1rhAP9T6DpURhP+hXNjCn3rvqFKBtZHD9iO
	 MiiunqNVnEvzuWMKv9zap74uiF9on9YbnkFn5Bsg9ekto93UvaUflk/bLHZ5rQN1Dwvrb
	 urtkSD4zTob3iSd5P0PhFEOJPOnyxmDXaZLGOizwQp5iHPlCda7o486CXcfgh1y8czJs5
	 GhaaQWP2eAYDBavwrp+Jtzc9rApfqEcAAZvN/JKBI9BP/crnWZMbXKV9jX4raXlhJhmi1
	 etrlsJMo+HT7IbqYEEEOzrcBKZAF6prVCEn7iKr+CSTUAsLWsYpMXQyAh0taZfDa/iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YsEPrFbj;
	arc=none smtp.remote-ip=209.85.208.47
Received: from mail-ed1-f47.google.com (mail-ed1-f47.google.com [209.85.208.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2F6D606A332
	for <dm-devel@lists.linux.dev>; Fri, 18 Dec 2026 15:13:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2F6D606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YsEPrFbj
Received: by mail-ed1-f47.google.com with SMTP id 4fb4d7f45d1cf-6b88aab58fdso230854a12.3
        for <dm-devel@lists.linux.dev>; Fri, 18 Dec 2026 07:13:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797606826; x=1798211626; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oXGQVXNJ9yXAbVFThIJEXBdtG7x6wfLKmvH+bcNcT+Q=;
        b=YsEPrFbjn+rdcdm0FVgO43ao3FOdtHa42Rn7peAXSTHPWHKfhE4n7qHh8DRPisyZMe
         ZEdPbLwlJWIBGcK5AVo/+q0CVWi7BEOlYcQQQ1w5A+KHeGbAKVq3qFiQGF3vaXPlln+M
         c7z9acB5ooU5W+Adp5uxs2e6v9s7V1DH8hSqGQOLrWeN2I7uwMt/JYRp3AubN0povvId
         erV/tm2K3KUU/ZfpEeQD5uOL8XZM4oqq7O8OXCWm/yOYHp7QH5xrXJ+p0BlSFJENoddJ
         3bxWUcsseTZpXWx4jngWbHb6r80L0i13RuTezmoZk4Iiq3lnJ/TmJYC6jOIKAFHHeAqz
         cUeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797606826; x=1798211626;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=oXGQVXNJ9yXAbVFThIJEXBdtG7x6wfLKmvH+bcNcT+Q=;
        b=Zw17pbI6/3A/1b4t2PPcNsevLn2H6vk4T59P3Lo2em2bf11yR3p68Od1ad7PXfr0Eh
         C0LWYK6aa68u3FlonD4knhuIDKtXni31gYBDkMIWCMU8AoiEv1Cn5ylkZUQ2GkDQl6eE
         JquFC95LlJKayauSJYYZd0kj8zhqvrIgBntV5wk0nJhYD7drnq3297Vq/BTGm0hpoElY
         v9C+bmf/droOLoKJQ5YCVl6a+nhHGrxHxuRgI0I+Ah9KkwORtf8efx9OG5MDrnEsxhXd
         xDA0Iy/5AgLSAaho+kurbrwsATx9Ss11pUMQlTHF636PW775Exd7ZNUdzQaQfNnTVjzq
         Wowg==
X-Forwarded-Encrypted: i=1; AL+hErHCmV1jB5oGvuUuG4KrUUEdFXVeTUkrEcV6bxooU2GvJQfmiZHHvxjkIRGUaPud9zjfGbOhLlw0jQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uFItEStVxrbUt7YrediZ3DXlFAVPOoYPmu3jkF6OFA1H1oyCObN
	w97oqhjzlbV9hZ1wECoh8CtxeSlUBa30YO3vNnzbaGN9RaictRcK4uM=
X-Gm-Gg: AZFdTZcVu/cLlzOeDgL4HzKz9KaRMrbbNYGthdZqDthhZA0AdtdSvlJHSjflJvJ+DDE
	2L8Ne5ckFQdkLg11mmWfMUS1ow6seLpErgQc358zWAz8Y96Bx1YocPOJVfxxVgtbKgtzOkBRodu
	veLgJWRO2hjWc+Wt5mRD4tgywkPHuAOEejL+Y+TzxLB5EQ58cpaB8u9BWB/SkSyYXh1TpEg8h2D
	7P3cHbzquhnygBeScbFZAsEzxeiToxQwjdI6rucyE1Gn4Izq2B8C523lD0ft0ApdPytw4WQDt1T
	qnltDkVQJihteBuYx/rIJRrKtHOhhrlOQ/HV2gCdsyTbRcrczHtlZb+PMgpEd6Mix+4ocioesf5
	9kdUM9ydTvT+cXINxuwMdo02JS2pFY01spxsOYG9MQOEVmSuIBY9XN5JWeGCuEnctGHMRLlFYwk
	oivxAHYRxiUgt4HH42oBgKFuxo1B5WNIAxy7QRQloozKUJ0c+JX8WUfNwm+qSEA3rf+5uAcaLia
	w87qiEzbbg6WRTNf6GFI3b+PAfNOaRz5kvkqbozWGMS7sPK/M3KXu0ix/vLv//mBgUSSb2bs7E5
	wFXCDfS/sgl0gA+qb/9vro89jGy/ll3DbG1KNTgs+dhLSeVSI0B1QUIy6CzXEVcflv3KF0pPjxt
	kgBXpjbZ6KyoTxxU=
X-Received: by 2002:a05:6402:795:b0:6ba:382a:57ba with SMTP id 4fb4d7f45d1cf-6cb346cdf87mr3365759a12.2.1797606825977;
        Fri, 18 Dec 2026 07:13:45 -0800 (PST)
Received: from localhost (25.red-80-39-155.dynamicip.rima-tde.net. [80.39.155.25])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eb7a0f44a1sm14744702f8f.16.2026.12.18.07.13.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 07:13:45 -0800 (PST)
From: Xose Vazquez Perez <xose.vazquez@gmail.com>
To: 
Cc: Xose Vazquez Perez <xose.vazquez@gmail.com>,
	Martin Wilck <mwilck@suse.com>,
	Benjamin Marzinski <bmarzins@redhat.com>,
	Christophe Varoqui <christophe.varoqui@opensvc.com>,
	DM_DEVEL-ML <dm-devel@lists.linux.dev>
Subject: [PATCH 2/5] multipath-tools: remove duplicate header includes
Date: Fri, 18 Dec 2026 16:13:30 +0100
Message-ID: <20261218151340.13534-3-xose.vazquez@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261218151340.13534-1-xose.vazquez@gmail.com>
References: <20261218151340.13534-1-xose.vazquez@gmail.com>
X-Mailing-List: dm-devel@lists.linux.dev
List-Id: <dm-devel.lists.linux.dev>
List-Post: <mailto:dm-devel@lists.linux.dev>
List-Help: <mailto:dm-devel+help@lists.linux.dev>
List-Subscribe: <mailto:dm-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:dm-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:dm-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-Patchwork-Bot: notify
Content-Transfer-Encoding: 8bit

Cc: Martin Wilck <mwilck@suse.com>
Cc: Benjamin Marzinski <bmarzins@redhat.com>
Cc: Christophe Varoqui <christophe.varoqui@opensvc.com>
Cc: DM_DEVEL-ML <dm-devel@lists.linux.dev>
Signed-off-by: Xose Vazquez Perez <xose.vazquez@gmail.com>
---
 libmpathcmd/mpath_cmd.c | 1 -
 tests/runner.c          | 1 -
 2 files changed, 2 deletions(-)

diff --git a/libmpathcmd/mpath_cmd.c b/libmpathcmd/mpath_cmd.c
index ec74a1d1..69344284 100644
--- a/libmpathcmd/mpath_cmd.c
+++ b/libmpathcmd/mpath_cmd.c
@@ -8,7 +8,6 @@
 #include <stdlib.h>
 #include <unistd.h>
 #include <stdio.h>
-#include <stdlib.h>
 #include <sys/types.h>
 #include <sys/socket.h>
 #include <sys/un.h>
diff --git a/tests/runner.c b/tests/runner.c
index eeffe08c..4325c5f4 100644
--- a/tests/runner.c
+++ b/tests/runner.c
@@ -74,7 +74,6 @@
 #include "debug.h"
 #include "time-util.h"
 #include "runner.h"
-#include "runner.h"
 #include "globals.c"
 #include "../third-party/valgrind/valgrind.h"
 
-- 
2.56.1

