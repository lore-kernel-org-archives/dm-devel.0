Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797606832;
	b=I5gqgIoS91dkdJnLasxmquVQlnn7lj//OWgwcpbAfQwJ/EKqWxTLPQ+qnj/Iyx2y0r/+
	 eDS44C/aydnH7kbPVw/C/EoGpZhoJcZNy0+4Nb5w5rFnzHUO1JVomUPBctU2byWN10VGf
	 dRpCiJq5am59IfGOo7SK7phiqFaMqlvDrBpgMx9snZaLxEl76R2FsIq18VzbA4DKQAuga
	 ou+6Sfo+uh8x/T8YZrcrf/T7JMAktem4fGKqZy3hYUYkxXohoszxlcFkY53oTlGO7H7D+
	 zh7EqzUO93UaydfzV0qjymulilBiTnJUy64NGaSvrvkI2o1cQr7zjnqZZBLLusbx8HA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797606832;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:X-Patchwork-Bot:Content-Transfer-Encoding;
	bh=vLqVi4zSMTVYqVposJlMG26D4tZWjDErlDkCEz0YL2M=;
	b=OrOjfpAs3Nc1C8Qr+kJy+4uhOgSMbBSG+lQVa+FK062/wjPXWeHJjcQvcxGL5XsdGBg1
	 uhIfqBtuzfoKeKG+weyCS/9UK010B4mH03cnKHZuSW8ItI88EaLP1zJf9Fip2tn9BSx6W
	 zpBbzi4/rjdxFX29ry4wQEe63AfDU/4hbWRGX+QRchwQQGthhtk3y+C8S/I4ugJsh0AZK
	 GPtMPlsWZ1xCbrqgQzz+5eRHMMPuUS9QUR2EGYrIw5XW2jIF9AAzwyqJObbAjaM2quJYd
	 tS97rpDxYMu7eHUmLLgBTEGcC2jo9bMEfLgPgxVjaprprEqGEuX4f1Qt30X2UGYR1NA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bDGcCBiS;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 633C060A261E
	for <dm-devel@lists.linux.dev>; Fri, 18 Dec 2026 15:13:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 633C060A261E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bDGcCBiS
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4a7a3b29c11so736905e9.0
        for <dm-devel@lists.linux.dev>; Fri, 18 Dec 2026 07:13:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797606829; x=1798211629; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vLqVi4zSMTVYqVposJlMG26D4tZWjDErlDkCEz0YL2M=;
        b=bDGcCBiSHYex0JQDn4QLM/mfONTZ9IUczTrKKh1vl1WfyuODI2Yg1+cNSRE6+h2NY7
         xL75hNZ3sOUdhQMKZ7tZdjSOe/pjDRI5CnZxVZIEVHvsQA+vXLqS+SgCYxJTTsh1K3Rk
         avAmPO4nX8cT3sF74DrgkLKmvGrn/g7X0z0JkVqeDKOyacDQ6tDvWZN/70SSzfnbFrs4
         vsWFYTFE7xkwWYPBW8EwzjAQ+qGnUh6RbfMjygtLBAlj5J/dWTFWZPYiBMaOZbOdVBpm
         1fN0ahbx1HZFkaNQG9KsCZrUUF7oUTU5lC+llyGNVTIBj9v6EfXyPpt0+olu/YIYkCak
         2Itw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797606829; x=1798211629;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vLqVi4zSMTVYqVposJlMG26D4tZWjDErlDkCEz0YL2M=;
        b=toW9hRyb31OfTbmyNVuXOiq4eBg39QIqONMjA4iJYVslrhheOiAH3zcUJ08CpU4OsX
         19nux8bDPa5nPK5lfVDwbt71IT0uQQkpJ8TjSq3Z3bvtd0vdUTQmd1UlQh27qECvAOJl
         zy2UTcmb0VbhTe8gPB7CLkk7PdPxFHMsiIDaACVGS1u+54hEys2P0h5K01xPn/mYXc+e
         eq1XIavTYAXB4KXgviyg346hFUiNGtj6th0D7TkbqRW6jw3lm8LcymXkHQyeGLm81PSl
         n+xk+oYvSGVJyfI+3vvGC3cLD4GzVFqY/chy//9Jjxl2V4/ueSQI49OSww4vrm5eDeUT
         NiNw==
X-Forwarded-Encrypted: i=1; AL+hErEa8iIe+dZXBZz70unBYSzZIVTf38ZCOnuS1NVSEah9FvmQfxdHlSRO0UAdpxPEgEyYBEq92LJdMg==@lists.linux.dev
X-Gm-Message-State: AB4q+uFq9Hz9ykjh8pm7COv5y6hssTN/6Ny+Z/QhxwPmCf+p8Foy/GdA
	yV6KGzB3Fm+jDHauCLURZ2G52BJ7AG2IPR2uCna2yDNODTWPBToWEHM=
X-Gm-Gg: AZFdTZfiI+h6OEz6vCD4HYfKvkhQOEf9l+g/4d6IG2/U6t6Eqp7DAO9C/zMycN8ZN4o
	3c0AZ7pQXpgcd/pCAL8dbqgSicEdknO1fMlHERJnoqT4AUDFWACGJMjMY2jIsD5cBFzgAyoQONP
	yXh7W0y1oMXKIBxAvE+9/Pi9K8WRF7L9/R0ro3TNhr+GRHTfewoE7lN7YKvFtJqYKIOw1L5P0LP
	mtdh97nLCeGAAVMXpQWkpTZNzznV2G2WAJMd0qegmFtGG37Pu99cAupu03rGBvMqAXgPEDYPrKF
	jR7ZV7+mblH6kOR7LX8kI9mbtYih3p90RxhHWAqB7xEFR9tNQ6Yq1wUi2miWXSnOqBqWGyRX29l
	lq4uQLNuou7YxBmFVm4JfEhNjOkmNmXerj9D6+8CC13TlgNzvQA3CFeDanMNsmWX9zNsYGJW2dR
	V8vYGe7IypACBQuvatSOi8pfvvsQpi/L8ydqsgikk60aH58+GxrAF/Sab+8+Xh1EIUtylBfAazY
	LhU29G2pempuK1uCHhmP2/R26OPW46dOOd8sJxSHTlMbh02L6qw86uUSQ09fJkAErIvy9QQ8mZ/
	/lywB/WtwUrct2BRMhJVrPG9hEawu1NxE0CCogEajA2dDo2Lx8dpL6M75GR/CgPiHCsykscjVxi
	pgnMnsmcx2VEP0ok=
X-Received: by 2002:a05:600c:4f4d:b0:4bb:b884:7ec6 with SMTP id 5b1f17b1804b1-4bd9deea49fmr91091395e9.0.1797606828846;
        Fri, 18 Dec 2026 07:13:48 -0800 (PST)
Received: from localhost (25.red-80-39-155.dynamicip.rima-tde.net. [80.39.155.25])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2a9581sm2438175e9.4.2026.12.18.07.13.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 07:13:48 -0800 (PST)
From: Xose Vazquez Perez <xose.vazquez@gmail.com>
To: 
Cc: Xose Vazquez Perez <xose.vazquez@gmail.com>,
	Martin Wilck <mwilck@suse.com>,
	Benjamin Marzinski <bmarzins@redhat.com>,
	Christophe Varoqui <christophe.varoqui@opensvc.com>,
	DM_DEVEL-ML <dm-devel@lists.linux.dev>
Subject: [PATCH 4/5] multipath-tools: hwtable: refine hardware entry comments
Date: Fri, 18 Dec 2026 16:13:32 +0100
Message-ID: <20261218151340.13534-5-xose.vazquez@gmail.com>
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
 libmultipath/hwtable.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/libmultipath/hwtable.c b/libmultipath/hwtable.c
index a6c1a06d..e61e7ab7 100644
--- a/libmultipath/hwtable.c
+++ b/libmultipath/hwtable.c
@@ -208,7 +208,7 @@ static struct hwentry default_hw[] = {
 		.no_path_retry = 12,
 	},
 	{
-		/* P2000 family */
+		// P2000 G3 MSA family
 		.vendor        = "HP",
 		.product       = "(P2000 G3 FC|P2000G3 FC/iSCSI|P2000 G3 SAS|P2000 G3 iSCSI)",
 		.pgpolicy      = GROUP_BY_PRIO,
@@ -371,7 +371,7 @@ static struct hwentry default_hw[] = {
 		.no_path_retry = NO_PATH_RETRY_QUEUE,
 	},
 	{
-		/* MD Series */
+		// PowerVault MD3 Series
 		.vendor        = "DELL",
 		.product       = "^MD3",
 		.bl_product    = "Universal Xport",
@@ -399,7 +399,7 @@ static struct hwentry default_hw[] = {
 		.no_path_retry = 3,
 	},
 	{
-		/* PowerVault ME 4/5 families */
+		// (Dot Hill) PowerVault ME Series
 		.vendor        = "DellEMC",
 		.product       = "^ME",
 		.pgpolicy      = GROUP_BY_PRIO,
@@ -495,7 +495,7 @@ static struct hwentry default_hw[] = {
 	 * Maintainer: Matthias Rudolph <Matthias.Rudolph@hitachivantara.com>
 	 */
 	{
-		/* USP-V, HUS VM, and VSP Series / HPE XP */
+		// TagmaStore USP/NSC, USP V/VM, HUS VM, and VSP Series / HPE XP
 		.vendor        = "(HITACHI|HP|HPE)",
 		.product       = "^OPEN-",
 		.pgpolicy      = GROUP_BY_PRIO,
-- 
2.56.1

