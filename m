Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.135
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798001644;
	b=k7hgofrSHFokiJAch9Pxu7grpRApJbTVpLKfSqQzx9H1mHlivkpM+406WP9MWRdXcY4g
	 AcgoYCGDcKa1GOw7Gox/EX2L8t+YDKR1ixhKJ/AST1eZBkohrNAqyCQtDVXspmYSOVEOA
	 Go6sEBesS3XctVxAbHHjDobX3ycr92iko59Lyw1g7Wgc6I6bb3Uo1xupx3GBCzmPBDBX2
	 ercNKiNoEwvyw+Xa4bU+ML3/kSRl+3LYwVhjo71rHvOFMIlD+DBJnQ4NbEENvq5z/HgiN
	 HP5831+uK3Gg8FocT2rCNVdMcFeoU3296meMZwmVzuqqo9s/21swvcbFBDc9DvTX74g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798001644;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:In-Reply-To:References:MIME-Version:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=53Hpk8/mMBFggicLRrIRS9+s1Uh8q27fvb70LqAZSuQ=;
	b=ZAUHmHmTert3pNj6BBmVWjmjT6IK+Sy6nZnfKobjm72yRYhzlwM3HnqDFqfEXjksF40B
	 WkPKnu9uVo4pkk91fUXVVR7OwLcIo4P6o/48lH7IkulY9hKYRfXw3p3ywnZAsEayp0QEa
	 8xmqt11SPC3kkC6SV7iEAPdTkgqIhMEKO9jmbvbMiD5IzjLDqbM6hTlx7fhu7YPGBPPo+
	 QBkNYgcStxJiE2Hkwx4K3otr8K10aPGgHLk2DgFcJrk/0e7lJXPjWY+4G2MWvcmeD9hsc
	 Kg9mBnWNDD6lS2VvyVRzirDvxVaNg6QM1n/9Bmm8R6dk1LY4KHZLjWs40MwdTskVEww==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=njGNvcgQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.135
Received: from mail-yx2-f7.google.com (mail-yx2-f7.google.com [74.125.224.135])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98805606A31A
	for <dm-devel@lists.linux.dev>; Wed, 23 Dec 2026 04:54:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98805606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=njGNvcgQ
Received: by mail-yx2-f7.google.com with SMTP id 00721157ae682-8b91d722c53so1870797b3.0
        for <dm-devel@lists.linux.dev>; Tue, 22 Dec 2026 20:54:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798001642; cv=none;
        d=google.com; s=arc-20260327;
        b=ZylWLbt1l6FzZDrj/9BpdcHcupDuHcR2MTj99KnBeZ8QKZoQu0qHNkYzDsi7rp02FN
         BxCX7DUHLyLFlEqc+CTd5ieMIrZyQ+6h74yThkvd8ykzsVNdhU55LyyXUDAX+/3bySCz
         Q/CNdP8vdzn8QTidkHhdRX+vT2Snu//QpTsggPgbHgbqboJANb3pN2olx6p/J+aVP3DX
         IQnaY4yH+GWmN2v7S+UZ3r0ngeZsI9y1qKBtCHnup1ThxPpl0ciLTYbpzV9UfBCxGc5d
         weLS0Oq+PQxAT59HTDshOKj4qJQbkKiwmLRCxqd45XewdF+l9OmuXhnMket01q3RROOA
         4bHg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:references:in-reply-to
         :from:dkim-signature;
        bh=53Hpk8/mMBFggicLRrIRS9+s1Uh8q27fvb70LqAZSuQ=;
        fh=gkYHrf7r3bJXxV3vDXzbT41iQR9hHX/6vVbhiGtPpTY=;
        b=aisXmDJF5CB4iUVGSCPs6YLJWdZqr7bSTOzAzfvRaFEAUE/IiwBHWMvc/H6gsPUaXW
         7wPVhzyWo8nOGGh38tdLqGroOlTTjL/GS3Ssi16vsSFOKKYgrv/l1KNtGcSkirSEHTta
         nI0366oABo8KU5Q3BHcm9rxMZm0U1Fy6SDnlTCpQ1RTvdycwbnrxz/DudnmmT+/s9zGT
         vurUgNxyKo6RezJPlbI5Y6ydg2gDhiz8C5/cyBcdTlLt4QDbmyMKiDVauYhxZSzQtlSR
         Nx+tQWhRDqKLFO8lQ+/PFuFFTkxLltiMr5BsAxtwQQ3iMW2oDR/vfDbjIZaO8ILy7kg3
         yQMw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798001642; x=1798606442; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=53Hpk8/mMBFggicLRrIRS9+s1Uh8q27fvb70LqAZSuQ=;
        b=njGNvcgQf/lXfPrG69XpNXNKbA6+TKpEIsbARxcswCRA4girlnGtbTHWu0LNCvhBnj
         Kr6HQD3C/GG9COegSocraNYXxxlbdfSXpNy3YJ5NANUXf9XsOuPUbjY7t225jeCCfXG0
         noU4b8EVESfVN90/KaNY7Bx79UX87QLlErGjUwsJE9AvzSgeL91hqjv50OUyEw2yG154
         sJFqT5UvVwl3lxZtlukgnDg8F/8uI1Y0Vw58jFoa1A4KDk329Nwi+xCOd+Y3NalrMgdM
         FlZXQASx1N2oudPSE80kSerXgmZrDxGG9xfss1JRw7cyq5X1JgQFvv/n3sIn4E3dGJ9C
         T5DA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798001642; x=1798606442;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=53Hpk8/mMBFggicLRrIRS9+s1Uh8q27fvb70LqAZSuQ=;
        b=DbW13gH+7WJgZOkBNORKFQNJ76IpXL8d8ysWUyWeftQBbUCQ3llvEvNvIyLlbwa8VZ
         oj2EZxGV0sleVuh1LP/9HrSFGsiHZppsTyiw2aWy8b/TCvwp8CmxRG+VrfStqfUeOoxo
         Dwl/o4BeCbi2dN8a24sjh/JYptqw8tT6LzONQ82wAISq9IHxyrCELEojxa9084zTSUDJ
         w9m7uaLRn0d9I1e/abGq92tTX19bZop3ddT/1AVGZ8GNOH6XvTYMmniJPrJ0K5Ejzm0Z
         zwLldXEax7IbEuJS/N8I1+OBNdqMj4+3CtG1sYClmfbtd4BPPXOvkRpI/PtyO21+vFT5
         9Yiw==
X-Forwarded-Encrypted: i=1; AL+hErFpfWXTwsmOQY5V5tkfjg9vWe6wa3aCSX5CLu6sA0NTaTGHtZyFEtw7gjSPU2F9UVmmQWza7Npadg==@lists.linux.dev
X-Gm-Message-State: AB4q+uF1wOzEWjuMZ5ue9GK8RDcWukdM2iRgJkc7dkqo6gcDuioK8dKC
	NqIY7xBCcd1c25Zmu6gjgq49uBp6taGNhNXT5EjiEG6DBKG5OvxsuK2W7QrtIskRxJ34IZGjY6b
	JcRQCO/nsYGsTTuoTbCgsYaP8LVHKpak=
X-Gm-Gg: AZFdTZcwEQ6jYHzAJfzgD+2iUYt+cN6KjDhBO7e94HXJm7VTY5/d0EY6ajfD/6p5u1I
	M2XozT/WOhmkndLBDOTEbJmxWRvdjtNoWtbGSm+E0xOySrpYDgS6FBijLhj8JDa9mZjHtFQX1ap
	o2BVuZOQLgeNdMNQTEcvbaGtj3wDhYlgyQC+iHhp94AR+AEj2+qilpABImwvEi1SivB7omgvPMo
	wShVILV+4Q6jc/qSI1RFZKdzPpn/jPtYbzt5ZNgaDK686NyfvnlNBH0X7avOLU1fIsRzqJEd8An
	7vcisbiMspQ41pAf74+srPQcFcLLkw/GTp2m+yZ5plZUfuMHAdmPWdiBmPODYswcEPhzYkVWqav
	elEMxXNIku7zwgxaJu/e71DN0cciSgwrGUopQRYKcx8DAKjWSxoLEy6vYEQ==
X-Received: by 2002:a05:690c:c10e:b0:8b7:eedc:cab6 with SMTP id
 00721157ae682-8b91930b80fmr10905047b3.29.1798001642361; Tue, 22 Dec 2026
 20:54:02 -0800 (PST)
Received: from 501727144966 named unknown by gmailapi.google.com with
 HTTPREST; Tue, 22 Dec 2026 22:54:01 -0600
From: Zhucheng Zhong <249707737z@gmail.com>
In-Reply-To: <ayqwQxouZ4EpeUM1@kernel.org>
References: <CAFme0OQa+t4z6GwaKbtg1x+xT3uFY20RH567K_axTS83px3Ygg@mail.gmail.com>
 <2026122125-playlist-hacksaw-dc09@gregkh> <CAFme0OQhEYfFfgpKp0vWqSe=x=VkNu1=a27i48+k_T=Snxw=yA@mail.gmail.com>
 <2026122259-fable-autopilot-84a4@gregkh> <aypHoj6oaTQ4Va56@hovoldconsulting.com>
 <aypMiWMWAEACeNXE@hovoldconsulting.com> <CAFme0OTKghZpECAZFfXv0RFYU8xSZdj96XStyTvHEQVaeba3Hg@mail.gmail.com>
 <ayqQaBqH0du9DZ44@hovoldconsulting.com> <CAFme0ORgJtRMPqJeV4w28hLkeqXirZ_okdH6X7-uUF29oppXng@mail.gmail.com>
 <ayqwQxouZ4EpeUM1@kernel.org>
X-Mailing-List: dm-devel@lists.linux.dev
List-Id: <dm-devel.lists.linux.dev>
List-Post: <mailto:dm-devel@lists.linux.dev>
List-Help: <mailto:dm-devel+help@lists.linux.dev>
List-Subscribe: <mailto:dm-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:dm-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:dm-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Date: Tue, 22 Dec 2026 22:54:01 -0600
X-Gm-Features: Aa3M54pQElNWUZ-N8Wl3QQiIexiuVmdNlgzmEgUSFxWE4LRFvvS1w_gegndS1ls
Message-ID: <CAFme0OSUTZynEfNNsg1wJWdyfy-6cbyf6sGWVR1r-h8hE0hjpQ@mail.gmail.com>
Subject: Re: [PATCH v3] dm mpath: set per_io_data_size to full per-bio-data size
To: Mike Snitzer <snitzer@kernel.org>
Cc: Greg KH <gregkh@linuxfoundation.org>, dm-devel@lists.linux.dev, 
	Alasdair Kergon <agk@redhat.com>, Mikulas Patocka <mpatocka@redhat.com>, Johan Hovold <johan@kernel.org>
Content-Type: text/plain; charset="UTF-8"

Agreed - dropping this.

The conditional is there for the valid request-based case; my reproducer
only gets there because dm_table_determine_type() inherits the live
table's type.

The real fix is 414d5e62cc15 ("dm table: don't inherit live table's type
for request-based tables") - it is in linux-next but neither v7.4 nor
master has it yet.  I'll leave it to that.

Sorry for the noise,
Zhucheng Zhong
