Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796181441;
	b=HG+k7MSlduvqXnTWHRqlSv7KioiG/W3kmUAJYQA73Sc23YFb3Rf7y2OuVJDQ0Nn+bmZh
	 8nZuTaq4j8SJstxy9iikFEyT7u9wsJXeuYQEadp4LcVQZYSDIMIe3VfNB897A0ckMsAAX
	 AAqbCbPu9uPQ8/nLeOAfef6aWQyIF+WImMCeluHzSRiHtUyuxSaWpdTmK4Xu+lyaR5Yyk
	 D46qL1xZRJpmVlXz0iR2X7ldPMUdvIBG2QXRfmrdXFg+tBUbKWFjItxoYPcFhTh1gh6Pc
	 rS7AJ+pGpTL027woXqJyYUnsVve9D1xmQwgJukeZp5q/UQDuK7RpXHf+h05VbPjmhrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796181441;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=qgiP4k6BjedDifTzWKwOPNUd0hCoyCU7pgJRsc4ljjc=;
	b=eD7AQ6iOjak48YlT66P41AR9etB334x5X811kOOGlyViU5hRu4OKFzKrVvYikdqTRbRE
	 r+B/2W9FUAs9V142EDmfdFCRSld0sYYejDHyBIzOqjHhSZ3WW+LtcDoUZiaAk2ZBBkb9f
	 M20wzdFyxCvXNzKcB3HK+nE7Fe7e48jxs3q597JBnnqdT+ILr9IAd2gWZcbuvY7aCniXM
	 guC1QMH7Yyjai5ws0npkMsvof6MOOwoVuhUC4iuMOxCAyP5AIg16IrpHyRDuOVMXtoufN
	 QXN/8ZXBT0EGPpL4BRtmQ+DZs31T2A3VXdL9cPVGOQFV6gWaCM/CYmtwHEiwhU8dazw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="iA85Dfa/";
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9EE860A2636
	for <dm-devel@lists.linux.dev>; Wed,  2 Dec 2026 03:17:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9EE860A2636
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iA85Dfa/
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bb6adaf0f1so105161245e9.0
        for <dm-devel@lists.linux.dev>; Tue, 01 Dec 2026 19:17:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796181439; x=1796786239; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qgiP4k6BjedDifTzWKwOPNUd0hCoyCU7pgJRsc4ljjc=;
        b=iA85Dfa/MRhv4muUmPTTJh9R28a0gHmQevn++tXtBBoc66pV1T8ctC/gqW+6bJCV9h
         QQhu1PZ8i3l3JG5Y7dmlVW9FtXoyeazS/IhEPvyHjx9uPeNDHGaQslHKft9L03ryldjH
         zwMXnrpmt1fPTl6liqL5J6TC7b7Qo7Ozmz8Ch7KbK4TQqZO5j8PJ9t+Hn6nY301+duzQ
         rJYbMWP+IfNpVvZlY3c9PEeg5IdHTF2EL5V3pcO+Hu58Vh9wTArRF4WVmmF/FGxlKPb2
         lixFkQ5BbYdxzR0udNoeX27tRPWMopxBnNcaCIBsKFkcs2wdVBZVQ/1S3pi4tk/E04/H
         hlrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796181439; x=1796786239;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qgiP4k6BjedDifTzWKwOPNUd0hCoyCU7pgJRsc4ljjc=;
        b=sW8RVsvbtmzRptPpWZ/7KfPO6QS6R2iNNC74Sy6IMKbtx82uRFJVjP8O25lgihkk9h
         8Lch/3LInI645/fxZ26ksYfEzp3iymcudRY711ot6dLPnix7zFk491L9V2iYNtfhb+mW
         gR21vlAbQRZxtqn9hZVLy+eSBTXvAUxZOLu4ZzVa8uggI8Au4QjHwWGiHCsiYUNCPXu9
         pt2jUs+foUyX2jX7h/0DNc66mssfnZvVBVQER9VOA/oWSzjUtRUX0DzMZ4vfxHmBmSbJ
         Eo1xMLPhMz3DTvY7aJcUR73ZhfttQuArpubN2lr1tXblwALZfIPAeHuXSl7FTPbs6OxH
         yIpQ==
X-Forwarded-Encrypted: i=1; AL+hErHRDwJKhfUre5Jbhc6hVKSNuLIyK1x6hpB+K5ahgBKhf6YyXf4SRhJJQgT4V4w7+D3r/ZFfGockhw==@lists.linux.dev
X-Gm-Message-State: APuU4Z+zBy1gAfqQkT9/pXYlAOJbTshLdTU1dUTG76LtHTRARowVABa6
	fYFmFyl7AmEnR99MAukGx4XnYKE1wzDZgSXSD/rITnEdZLUGeAlNMl2U
X-Gm-Gg: AZFdTZfjkQNkXkX9UpRcqGWWPjXAzc8IN54VUiTNFnfkDQH4CZt8hnSlGQVmJ4qQarB
	l8viZVQ0juh/mulQNiK7gx//L8Mok/P0r14IbIBelSSxbQUYvyWgywEEtHx/vwxYeAGFc8v4gMi
	hKJYJSy61fftl4c9AMwI3g1mJUTyRU+/VQulLu8uilqpdhyUuCu+R6sSuKJejTl/ea68lrl84p1
	nVy/LqfEl2+hWcfvuCPhgUJXihqZ+cspH011GvJxzGPcJTVeSK9kO9zgNu52WAREA3OMNcph8um
	BIhdNf8RgqCmV6bWxgvBuivRwI4GUiBisqEWKeMj/xbkLcya6Y/XKaH9Yuy1dPLHYACWm8PRwHo
	DDlWilZ4kJHfuqsS8GyWYwWKv2xmH0gzudlzzU33v/pfspRzGzhi0DB2rJ6F1mxJHPjaKE8yvaq
	UfRK1CZZJfcm1nsPCbJbdII+ku5pf0zfCgz1a9lvYEnOjJXyv7QBTECF9C3EWba7TEpsKg64fw4
	fENo0gh5rVJcnN5Z9FnS8luVSnIy4lRW/z22Qxip9cWyFMcdyQJ/03tDT02EW4rhlMJo7UoItXP
	E64+nsqQwyAIlfUaTbwo408Sq2n5s86KqNS9XA==
X-Received: by 2002:a05:600c:848d:b0:4bb:6b6b:fbaa with SMTP id 5b1f17b1804b1-4bb8880fd0amr768523365e9.16.1796181439158;
        Tue, 01 Dec 2026 19:17:19 -0800 (PST)
Received: from NULL.Home.net ([2001:8a0:7280:4000:12d:c3b9:cecc:8966])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4b34e9c3ffesm61468691f8f.19.2026.12.01.19.17.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 19:17:18 -0800 (PST)
From: Eric Curtin <ericcurtin17@gmail.com>
To: linux-kernel@vger.kernel.org
Cc: Ryan Roberts <ryan.roberts@arm.com>,
	Alasdair Kergon <agk@redhat.com>,
	Mike Snitzer <snitzer@kernel.org>,
	Mikulas Patocka <mpatocka@redhat.com>,
	Benjamin Marzinski <bmarzins@redhat.com>,
	dm-devel@lists.linux.dev
Subject: [RFC PATCH v2 10/13] dm: Initialise swap_bios from the runtime PAGE_SIZE
Date: Wed,  2 Dec 2026 03:16:31 +0000
Message-ID: <20261202031647.1690622-11-ericcurtin17@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202031647.1690622-1-ericcurtin17@gmail.com>
References: <20261202031647.1690622-1-ericcurtin17@gmail.com>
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

From: Ryan Roberts <ryan.roberts@arm.com>

DEFAULT_SWAP_BIOS is computed from PAGE_SIZE, so with arm64 boot-time
page size selection it is not a compile-time constant and cannot be used
as a static initialiser for swap_bios.

Define swap_bios with DEFINE_GLOBAL_PAGE_SIZE_VAR(), which keeps a
plain initialiser for a fixed page size and otherwise assigns the
default once the page size is known at boot.

Signed-off-by: Ryan Roberts <ryan.roberts@arm.com>
Signed-off-by: Eric Curtin <eric.curtin@docker.com>
---
 drivers/md/dm.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/md/dm.c b/drivers/md/dm.c
index 38eaae8ac9b4..d47412e0b957 100644
--- a/drivers/md/dm.c
+++ b/drivers/md/dm.c
@@ -126,7 +126,7 @@ EXPORT_SYMBOL_GPL(dm_bio_get_target_bio_nr);
 static int dm_numa_node = DM_NUMA_NODE;
 
 #define DEFAULT_SWAP_BIOS	(8 * 1048576 / PAGE_SIZE)
-static int swap_bios = DEFAULT_SWAP_BIOS;
+static DEFINE_GLOBAL_PAGE_SIZE_VAR(int, swap_bios, DEFAULT_SWAP_BIOS);
 static int get_swap_bios(void)
 {
 	int latch = READ_ONCE(swap_bios);
