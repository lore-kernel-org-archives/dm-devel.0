Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797637669;
	b=zNqCDvYtLc5a+jbXRaEJWx+rQ8FioAzyB/4SdoXBws8lUcGQnRX/pRN61m7LrOH0czWl
	 K0pN8LDK8RqGm7TutpMHK9YsvswNhVz/Y2Jtb8aM3LVqZ1Sw9C7fCe5hAx9FotfO6UtjI
	 tpSto1VrvjjD6JOErAJgDLwLCVMwJ6PPB9fjcHtzuUuwYOyucucXAEy2xQ1QMjVZJlecP
	 5NzvFELgVS0uOn2JLoOWW22tLYjdlJR01pD2KOAOKsk+XWGMDkBdq0SDvEFVPLFK9yok6
	 2opXSGgyfTuG+0c7HQqHlSTWAZEhPCkIVlsDfhQ241kEOUhBViImeMmXFXJOMNKgFuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797637669;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:To:Cc:In-Reply-To:References:Date:
	 Message-Id:X-Mailer;
	bh=N/1Jx2QjwrWcjHHE1z8SZPjXGyez9dTP8z35+ADLlSo=;
	b=pFEeF25f7v45muNOEvrwVHxtfgDlFYLfzeZiYv8S+L76RpfCF5sK66/Ubf9Fs0FOHdzK
	 jQ6E021KtGWNqjiHeNwGSmy4C/5NyJEDCHKk0/rC5vnFMMWvmBmXQSPx/FTaPh5KxSJso
	 sn+54IT9FTYJWmnuOfy4NRJ0jUCygMPZB2xwbSPsLNfGTG/EwVYhZQQVS3XPGMiuFXuqB
	 6IiehOt4J2+VmCquZ14dld/4jjyMKcgfELKiK5owIP5mrnEEaYkbUJz8vngv5ltq2q1ld
	 E1qJmhME0gsT80ppOc3AKO9xIq7AjQOfltGki4odJDcxr+RbOcxQljJ4K+HGjdKleTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=dStAEdpU;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66D3E606A32D
	for <dm-devel@lists.linux.dev>; Fri, 18 Dec 2026 23:47:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66D3E606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=dStAEdpU
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bdb10988eeso236555e9.1
        for <dm-devel@lists.linux.dev>; Fri, 18 Dec 2026 15:47:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1797637668; x=1798242468; darn=lists.linux.dev;
        h=message-id:date:references:in-reply-to:cc:to:subject
         :content-transfer-encoding:content-type:mime-version:from:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=N/1Jx2QjwrWcjHHE1z8SZPjXGyez9dTP8z35+ADLlSo=;
        b=dStAEdpUD5xKKunEGe3F5sxUZr2CUQgDbqqCnVtct+xyIe1bnENMWwFz2sFLEFjRse
         61cGdsCKci1S6DXMGnjJTzEYhFH1g+OtHYUAyZGusjkyYkOumikrXiSr+cwrJbHpzZah
         FZuNZtt5aBhOGFkey0TrrF8dme8erL0tQWQbDI5H1m5aUVCX8nAD4D+DWzGB/GUgF2k4
         3Ho+b7u5QtEy2ukLxJqzE74TfzUQgfCynS4qJlL16lC76Md0P1k+3AUPhN0UCycvZcFX
         vZ7QSIQOy4djPPMcMoETKNgAq1cdv2gdw3Nub3AkiYw81latOKtwF+M2ImYr6A4ETMXh
         z6/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797637668; x=1798242468;
        h=message-id:date:references:in-reply-to:cc:to:subject
         :content-transfer-encoding:content-type:mime-version:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=N/1Jx2QjwrWcjHHE1z8SZPjXGyez9dTP8z35+ADLlSo=;
        b=poc+O9kkHjV9SqoYyBgBFNCoF3bOkA+24aK7QhKeb5PlmKKbP52cO8Xeog38Ovz1aw
         WSgS5A6C+wNkLXrHUr3u6dL0o8dGA2lm3v/RjJxvuVVQIHC/654U4rRXGjg08a4ABBM/
         kNZT0BYYLkNOgY1MV0G0TEOFxn8gxTzu2jsutpCrc4zHm0P3GQCXLwhpPMqSQMRxwhYZ
         C1QDRIORKVuAWtnAPboQuBL0Eebj+I03nQAFYM7GEzNSuDNzEm0k+FE/ik3o82fsVKoQ
         bE4x5ErmLzu/pEo4znLa37RgGMuVAAWeMli6+0UJqaItETmjau6ICsHoiq/x2RBeekLR
         5eLg==
X-Forwarded-Encrypted: i=1; AL+hErF8ucMgnOLab5XvSPPLXaVd+zGXJA1trccv6S94mqaih1VXJUNihysBpOL382kkwJzb2Oq7lWdMGw==@lists.linux.dev
X-Gm-Message-State: AB4q+uEVOFr4SnhJ3qnkCxVRdo8KVELKB/t27ip6yBrqNHUciFWRpz2W
	G1UpOuxNytLjtoF5WizDU28wQ/tqBELyqzSrLB08tiNPrQpNscll8OJPl0kHpDTCm5I=
X-Gm-Gg: AZFdTZderqUdo4HvTs+QtSPFZGY651GIBNKGyEPufAxDYU7Nw/u9YwIPn3fICg5r5+s
	U6Yyf7thIL2zMrv1sEOqUeBE8nKdj9x6pPFkQFWHxhJMJv9pqFw1hmyN1lYC60LsGSglbOE3a2f
	RXWnDqIOH5mRWPIx0md32EGq/Hz/BFUhRb6zMFLNDhlMmsIVtmcclnarl2M/hUvNZ/D01OaPp+F
	GqY/F/B5igbolZlZ24m2LCrz6LZ7g3v25qev6/6ato8Pf1jis1G0nWBA2Pmq5cAbd53HxTQExIU
	pw8ITI0ZIxI78N3M57efu+22JoNWPR9UOJlMy/ARPDx8ylSsfE9iOVzYLI9e3gdX7t7cUY++67M
	hqBIRr5qMY/fOEOXlS4Tpzd6HJVcmTI8CYLI9ov3Uvc55doBh93M5ZfnFZAjFq8YE18dgfM3qP6
	vq1CK7laLhEodEUmq1TUvC4xlOIaucjFZKpoZn43VYCxatFFQAAYoG9rXfqo2Xi5K1+0g7+Zuk2
	HPdbDJTgsS+AxuPfMPwvTqcLDo6R7xzlfD5i0WeioxjW5kvKdAXbIQ795xAxN3AXP9JWQFLbeDF
	agJpeA2KQ6a1UaNydQZI+xrEgCc6ObeAFfcFnNepFsBd3Mu7I2wZyc/MBmKthEPBMnTYgMkyql0
	tRTXvTQgTOdXSaCOtkKPwcE0Ls9JGBRE4m+9w0Q==
X-Received: by 2002:a05:600c:4e16:b0:4bc:28aa:96bf with SMTP id 5b1f17b1804b1-4bd9e116a79mr175853245e9.23.1797637667660;
        Fri, 18 Dec 2026 15:47:47 -0800 (PST)
Received: from localhost (p200300de37172700e7f885d729fa4be7.dip0.t-ipconnect.de. [2003:de:3717:2700:e7f8:85d7:29fa:4be7])
        by smtp.gmail.com with UTF8SMTPSA id 5b1f17b1804b1-4bdb104a8f0sm3562905e9.12.2026.12.18.15.47.47
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 15:47:47 -0800 (PST)
From: Martin Wilck <martin.wilck@suse.com>
X-Google-Original-From: Martin Wilck <mwilck@suse.com>
X-Mailing-List: dm-devel@lists.linux.dev
List-Id: <dm-devel.lists.linux.dev>
List-Post: <mailto:dm-devel@lists.linux.dev>
List-Help: <mailto:dm-devel+help@lists.linux.dev>
List-Subscribe: <mailto:dm-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:dm-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:dm-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 0/5] multipath-tools: docs, hwtable and cleanup fixes
To: Xose Vazquez Perez <xose.vazquez@gmail.com>
Cc: Martin Wilck <mwilck@suse.com>, 
 Benjamin Marzinski <bmarzins@redhat.com>, 
 Christophe Varoqui <christophe.varoqui@opensvc.com>, 
 DM_DEVEL-ML <dm-devel@lists.linux.dev>
In-Reply-To: <20261218151340.13534-1-xose.vazquez@gmail.com>
References: <20261218151340.13534-1-xose.vazquez@gmail.com>
Date: Sat, 19 Dec 2026 00:47:45 +0100
Message-Id: <179763766538.588906.10963511994157683173.b4-review@b4>
X-Mailer: b4 0.17-dev

On Fri, 18 Dec 2026 16:13:28 +0100, Xose Vazquez Perez <xose.vazquez@gmail.com> wrote:
> multipath-tools: docs, hwtable and cleanup fixes
> 
> Xose Vazquez Perez (5):
>   multipath-tools: collapse double spaces after periods in man pages
>   multipath-tools: remove duplicate header includes
>   multipath-tools: multipath.conf.5.in: uppercase acronyms
>   multipath-tools: hwtable: refine hardware entry comments
>   multipath-tools: hwtable: add Lenovo DSx200
> 
> [...]

Reviewed-by: Martin Wilck <mwilck@suse.com>

-- 
Martin Wilck <mwilck@suse.com>
