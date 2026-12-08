Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796731685;
	b=26umanpZ43tcLLr7+o8zfbu6flaLDWFQ+ea24QGeow5gOsNn1EtbeWKM9IXykuMWMgZP
	 u4sFA0Xxr6mS+lT7P6xA3KXfewSeLGJ0JpX3hvfRURMptsml+9paFxSGquAleHe8OXZid
	 9Z66CHIizDBdA3wNycQyjBiJdVndighabkH3omFX5xwbPtaDGexfR8bSMWl8FkYmNxapo
	 Ey/MqUgimyoiWZiA8eCC52Be5ySQ5rGoKiiXyasiK31zq+fHg8TGWfklO10/3/AxPj4wF
	 ds4ofJokBP+KyGtgH/F4vLFenVsOBxTMAFrjbgNX0BYJAT8ZdRWpq6nSnJpDrEcDrFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796731685;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:Subject:Cc:References:Content-Language:
	 To:From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=R29Hpz794DXEjQNohtxGs6l03MW5gw3ajjhUN2QpTak=;
	b=mxpJ3HJmuJ6gRX+n1e3ZnEnTcXbRfCAeSc9XX3qR5VRP6MMmO+UpzBfu6kDUqHNl5FxC
	 oXRjOui/VAv7+crtQabQS2fYMr6DDANZSpG6RezxGWvwZpv3bI34CRSKaKokqQtWjExpE
	 ibYyCN8HqBwxROwX1TBLIbZtgdj/ViFYps1fPI7oCQIXI9jRQEPshUzD4XDgnZvlINSgg
	 +4D2NO/+NUV9KFOsYf8Hm9KYWeCUnouN2R9KlFZKAz0uunbtxtjuLhsyYWwqZPKlDL/Wo
	 MlD2qk6HnuGezpqhPROC/zLShcyFp/qvTVOR2nK0E4UWcRqR1KNrf61cMpBfY7X0VaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M2KxoKt1;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 074A2606A31D
	for <dm-devel@lists.linux.dev>; Tue,  8 Dec 2026 12:08:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 074A2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M2KxoKt1
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4a440c9e13aso665125f8f.3
        for <dm-devel@lists.linux.dev>; Tue, 08 Dec 2026 04:08:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796731683; x=1797336483; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from:to
         :content-language:references:cc:subject:mime-version:date:message-id
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=R29Hpz794DXEjQNohtxGs6l03MW5gw3ajjhUN2QpTak=;
        b=M2KxoKt1L/+CxG9Z4kujYWU0fBeBc6mVx4p/kCMRI5HYQzQYRgt1enGCKcMVV9jUXh
         6Jcn2eJOL2y+6grvBOCbxvYmr6dhtT+kA3yiNHm/r6cNQ2eJWWazJ5YgRg7jyqOlt24v
         DwxZaBwSdMSmsj9xZJEAEPISLh/hzbmhdI2t/BSktnCnEkAB68yN6VreSjhgqlRPaL9s
         wWUFbeI+Qtgy+VLYzibNNkv4ni0Unds46HpXe4dtWWYyDoqCLqH2C6YfiNO2Uz8UL2Uo
         1UeffxpuEFzgilkjuvhGkU0kwnCOAvB40TOD18NaqH70R0Ps3Ztki5DoSXwqyCRgKnsL
         Tzrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796731683; x=1797336483;
        h=content-transfer-encoding:content-type:in-reply-to:from:to
         :content-language:references:cc:subject:mime-version:date:message-id
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=R29Hpz794DXEjQNohtxGs6l03MW5gw3ajjhUN2QpTak=;
        b=bW2+KQBGSfg7zZArErUOxTAm0AFMfpraa9UG8WwXI171i2jwe+x97rUPmnaYdqql+H
         8ak5Oc5VGjXwzYnceSzejl5DdX7lSx7xZH79Woro1MhzQqSNuZKqQXvadc30WeOBV5Xf
         rTRqsWlmrJGN6BYU5UeGXp5CzasJBQfFgRuvHhrbKVQBNxOZMWAfi9nVlifvI7H8MRoZ
         dNSDDfXclEkvMTsSwmRRx4HqwZYET68FBh1z8XBsUD1gDUPcloEDHD7tyTHf/br7Xg1f
         NtZ4iHbzySJXgJs256RQI3oLmpVr7Cr8gwd9EJZMcH1HpLGQNXT7SDqfAhm1KjG3T36v
         mb2w==
X-Forwarded-Encrypted: i=1; AL+hErHup2pOBIDvgEU3U3qTIs1B4xEcuLX6c51XbciTkjRv91KBnx42J9wTsLdrkNK+cuyI5Q7fvTSOIA==@lists.linux.dev
X-Gm-Message-State: APuU4Z9oqHF2vQ/va/h/Yvnadxv3lAddccaG/eCYLVyyYqqfwinYH7A1
	C5+9WRbV4yoalysOXseeXu66NWf5k+G3VV+S3Q1pdPtIi4FikH3+Wfg=
X-Gm-Gg: AZFdTZerzXooba3q94esY7tEEbke6StV4vQawbSKB4SQ0UHJN59sl/vECiE5/DZ4GKs
	8fWc7SMefO8J1y8kwiLKGCikDcYOGuzHZDacNj9k6McUsi43Qwh4oXSxLlPA4/8qSv20qb9sKik
	VzShqqvt+MGiFvxs2RJbp7RJZri/y2iiXFP5p7SjXDxuw35bP4Ekk/0Fhncs7PxnY3qoq86pSMm
	M0xNbEz3oyNB5NRPG2KOd9aU9e3hWG1rArEnNESCtRYbUhX2lcyUVkh8nkK2SR0RP+PlvhvmvIR
	MqaOmI3NxZnC4njbBtMknWlmWq61KqHL56jCzBRhkvBm9WYDr2zvd/tCd53l9xN664Ehvjd8gnk
	EKqCydRGszg2d5TF4gkA45Fh4J7l2syMYxal6T34CLNDyFW3kJwqfGSsKKbr0rC/c5tyk1RnHdv
	YXpJMU9r7rCSUsN3JqkuVV8I9N9uKaFj0e5zMnVRBV5wW7qrPJuBBeTiUS3yRDzNEqcWbZcg6i+
	1HQaPdu+e9EGtWgjHUebF5Z8ZuC2bhRH9zFYGFWdznFZvGJrX64T5Fh/HEEHl8qakd0vi3TmMwq
	3/PTmNxTd6LxDMNw7zo3xQEELfwJoSbHjxNkshm7tipmvvr+gJwPkzhs4jkbqcbn3Ls=
X-Received: by 2002:a05:600c:5707:b0:4bb:b884:7ec6 with SMTP id 5b1f17b1804b1-4bbf101f084mr143868665e9.0.1796731683026;
        Tue, 08 Dec 2026 04:08:03 -0800 (PST)
Received: from localhost (195.red-80-39-33.staticip.rima-tde.net. [80.39.33.195])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc07c55014sm48147365e9.2.2026.12.08.04.08.02
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 04:08:02 -0800 (PST)
Message-ID: <d8004481-982a-4af1-afcb-f02b5d5fffbd@gmail.com>
Date: Tue, 8 Dec 2026 13:08:01 +0100
X-Mailing-List: dm-devel@lists.linux.dev
List-Id: <dm-devel.lists.linux.dev>
List-Post: <mailto:dm-devel@lists.linux.dev>
List-Help: <mailto:dm-devel+help@lists.linux.dev>
List-Subscribe: <mailto:dm-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:dm-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:dm-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Subject: Re: [PATCH 5/7] multipath-tools: multipathc: print version string on
 startup
Cc: Benjamin Marzinski <bmarzins@redhat.com>,
 Ganesh Andhale <gandhale@redhat.com>,
 Christophe Varoqui <christophe.varoqui@opensvc.com>,
 DM_DEVEL-ML <dm-devel@lists.linux.dev>
References: <20261125102605.82009-1-xose.vazquez@gmail.com>
 <20261125102605.82009-6-xose.vazquez@gmail.com>
Content-Language: en-US, en-GB, es-ES
To: Martin Wilck <mwilck@suse.com>
From: Xose Vazquez Perez <xose.vazquez@gmail.com>
In-Reply-To: <20261125102605.82009-6-xose.vazquez@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 11/25/26 11:26 AM, Xose Vazquez Perez wrote:

> Cc: Martin Wilck <mwilck@suse.com>
> Cc: Benjamin Marzinski <bmarzins@redhat.com>
> Cc: Christophe Varoqui <christophe.varoqui@opensvc.com>
> Cc: DM_DEVEL-ML <dm-devel@lists.linux.dev>
> Signed-off-by: Xose Vazquez Perez <xose.vazquez@gmail.com>
> ---
>   multipathd/multipathc.c | 3 +++
>   1 file changed, 3 insertions(+)
> 
> diff --git a/multipathd/multipathc.c b/multipathd/multipathc.c
> index cb3d6f87..bec6468d 100644
> --- a/multipathd/multipathc.c
> +++ b/multipathd/multipathc.c
> @@ -16,6 +16,7 @@
>   #include "util.h"
>   #include "cli.h"
>   #include "debug.h"
> +#include "version.h"
>   
>   #ifdef USE_LIBEDIT
>   #include <editline/readline.h>
> @@ -297,6 +298,8 @@ int main (int argc, const char * const argv[])
>   	int tmo = DEFAULT_REPLY_TIMEOUT + 100;
>   	char *ep;
>   
> +	fprintf(stderr, VERSION_STRING);
> +
>   	if (argc > 2) {
>   		fprintf(stderr, "Usage: %s [timeout]\n", argv[0]);
>   		return 1;

This patch slipped into the tip branch. And as agreed, it was not
acceptable. Besides, Besides, Red Hat is working on a proper fix.
