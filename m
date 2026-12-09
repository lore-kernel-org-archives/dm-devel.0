Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796850350;
	b=CDpuLikGYH8QJGfodv21mkzlMe698RynBOyV5STgEqvnpLxhbddhvSjuIHx/NbD3UKow
	 zTXGiYxLedKcb7DRB7yrQ9KaAsOYtBSBWBnexff863zQ23+29S6lo9hOshqsEOoUx+ccc
	 ZJQQtj5Px1tduSvSBJW9lwjCE9ce8qRQ3HBS2CEuFmrv/GbkHgZjTfm4ilHnb+yiUMNmJ
	 uEeG+KibNCqlH7CE6E6SQQT5fzjF2pjulsrVD9XX/8+CqURJBVV2tCyhXhUGtv+tGXuoh
	 1lIAYzDOQspFx84GegFJUphyzK2Em9VDtZZgnF7UUSEyx4Z+c+OijQFU2HNjbQiLS/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796850350;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:To:Cc:In-Reply-To:References:Date:
	 Message-Id:X-Mailer;
	bh=K9ABe8i3xNNsWtqR6qdEl4DN9adTkxMHU932mODXYvA=;
	b=tI++uVKZFKho4twhBWqcUo6PU9HuYciryJgn967aFv9mZM3tirXuQdX0dvdYKtStdP9B
	 rpXR1BHFznW91tinJYI0yAWU/wTNp0qeg9TaLPUKlJdLMaXVv9tTKmvLSLLcBEjT2FiOg
	 BMoJtnpk+ZMa7B1hSOcp1+y82M8+KqPATI70Qk4P7YNLeO10GdK1VZ6QJJ5DQR55u/VpJ
	 M1qdRHX2imovxrC5kTt2b5J+ZOQfNYFiPkZQA4K0v/sRHXJcYdPYecw00728xacpN1Oiq
	 fprCsODASk/Pyn36E/vG7hTXV9Jc1IqmnhNxGW5tFViKJJNWO7+HPJilPInlIL93ygw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=Yu+zGiWW;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1788A606A329
	for <dm-devel@lists.linux.dev>; Wed,  9 Dec 2026 21:05:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1788A606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=Yu+zGiWW
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4ac08f4a0b2so1162037f8f.3
        for <dm-devel@lists.linux.dev>; Wed, 09 Dec 2026 13:05:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796850348; x=1797455148; darn=lists.linux.dev;
        h=message-id:date:references:in-reply-to:cc:to:subject
         :content-transfer-encoding:content-type:mime-version:from:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=K9ABe8i3xNNsWtqR6qdEl4DN9adTkxMHU932mODXYvA=;
        b=Yu+zGiWWGgCpWUnjRQytijtV+/H1Mlz8s0KmMwnLIr12+rk6Oy9YW6AdyQtRa/Bwps
         WwSavCShwLAF8vgXA8VuZ4rSZFLdt+crQoaP3B8Sr5DpKo9VNxj95mO3b5fTeca+HYp5
         TQoLiSdRUG1qvPD8UxnpC7nD8llToiWmqxjx1lEgGgvI65idk1RPA5i/P4phKT7mTo1i
         yu59baGTUIgmY10kMAKt14ivLHLZ/n+Dh9876EE2HASs2Nvnwe8jmD62og3jw3IMvdRT
         f48Ft54Yj4c1CKPonVHVLLbXmQjVxx/W8K5khMC74L5xy+XoBT9xCu4aGmlsmqlDkiG1
         a0uA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796850348; x=1797455148;
        h=message-id:date:references:in-reply-to:cc:to:subject
         :content-transfer-encoding:content-type:mime-version:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=K9ABe8i3xNNsWtqR6qdEl4DN9adTkxMHU932mODXYvA=;
        b=DyC8Jfzd4T9YQPvN5PRUDIDauEllQrQKO8FG6ENsEggCt6KR86DsCs5AeCh92DrFdJ
         crA6jtLFMtLEmXQDIMBfuBVx/Kfuw4uyGpGA8ai/wbQiA+jNb8viHx8m9j8GV3/QaDdT
         7pjQyBDIgfA1mL5xkyMLvNi9vV6Om2/hVpdxCSxkiQIzmseS+4kdmYmcQZZyVlK4Pc+r
         7Wl19lEUQTbKjHULrc6CwktC3CmbSNtxhCHgVX5L0b/+75J8+LM2ph65wkntGRIfhqhl
         kmibMgEsdlaMkISCn01EJ3Nfr3YMn7kW+p+YLM5l4R1T/FFX8xHH4Kip+DVDrUYwttir
         UdkA==
X-Forwarded-Encrypted: i=1; AL+hErHUu7HIzLyyOZYqaopgDS2OoLmNy0JPT5aWZF26nue5A66NcXabVbFxEwDDchEQ9VzBvXwJJtASBg==@lists.linux.dev
X-Gm-Message-State: AB4q+uHC+CVxb0pFhSLhvpOWe40swwA6TPUc2MhT+6vZoiw2K/F5b7SZ
	QWAh8DA6RVANd6rnSYXiKScKsgRQG95yOOo3PtppkbXNvomiLstLua8wcrgJueVDRQo=
X-Gm-Gg: AZFdTZfACemEZ7BaK6wgwkm7DNpf8Ja6V9KCfUZ0DUgFwCGfVm6nb4PW0npdeUls8HM
	+i+4b9/JndONgQeWfGYUXlmzla7THCz7WOcuordcmtUEi/8ff9xFMn7D8A9jtqZAjDrDPboq1jf
	PE9UB4zX8DZSGBl9LqTeFJ5KIC98P4UBFk1fpjE+AxYhfHQcHexnFt/GcExZSUBNhl7aQXp3tdr
	NWaPRn+erR72/FenPyfJaew6oxnMV4a+uqGq5D2cwVf9cSog9C5F0R8ouWphzQNXowgtpnwqHzQ
	GDz4G+xr9Hk3VsyYsmLow8r/kijnK+4QfUrW88J80YC0SLPUfmsXMht+JkKxC0yeL515Z+1QDkx
	EBEXiWODgSmg3Sb2W73etkBjqF+IYaTkDPs8MZvY0Lcwe7QRSiaUFVIeS9jbiwYpFUGfJFBdPxn
	3XTc2XerAkoqfL3cCb0DgzIwmU6mdKItkNIJkfpPlK8mejEW8okSgV7RbGJhyvbQUJLTi9mJK3E
	iXQtKADDgucVY8hySj4LHW/+1deeD/CkaUUADFOqP6fuekVqv3NvE6vam+T5mKUkXbjD98ax8IR
	72eeVbeuHl/+Y/g5ya0QWaQ97eLPb/+5PijaVmEODDprJMv1Q6ZdwD0oP0cy38+KVRKrWwKb836
	9NPNj9cNN2XPvr56I
X-Received: by 2002:a05:6000:258a:b0:4a4:7328:21f1 with SMTP id ffacd0b85a97d-4e047fedd30mr6871007f8f.24.1796850348322;
        Wed, 09 Dec 2026 13:05:48 -0800 (PST)
Received: from localhost (p200300de37172700e7f885d729fa4be7.dip0.t-ipconnect.de. [2003:de:3717:2700:e7f8:85d7:29fa:4be7])
        by smtp.gmail.com with UTF8SMTPSA id ffacd0b85a97d-4e027be5d60sm9164513f8f.16.2026.12.09.13.05.47
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 13:05:48 -0800 (PST)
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
Subject: Re: [PATCH v2 2/4] multipathd: add infrastructure for uxlsnr
 waiting on events
To: Benjamin Marzinski <bmarzins@redhat.com>
Cc: Christophe Varoqui <christophe.varoqui@opensvc.com>, 
 device-mapper development <dm-devel@lists.linux.dev>, 
 Martin Wilck <Martin.Wilck@suse.com>
In-Reply-To: <20261202045918.224384-3-bmarzins@redhat.com>
References: <20261202045918.224384-1-bmarzins@redhat.com>
 <20261202045918.224384-3-bmarzins@redhat.com>
Date: Wed, 09 Dec 2026 22:05:39 +0100
Message-Id: <179685033925.875024.14247704219031117364.b4-review@b4>
X-Mailer: b4 0.16.0

> There are multiple things that can happen to multipathd and the
> devices it tracks, that multipathd only finishes handling later. User
> programs may need to wait for these changes to complete before
> continuing.
> 
> This commit add the architecture for waiting for events to occur. A
> future patch will add the ability to actually register these wait
> events. uxlnsr clients waiting for events will put themselves on the
> wait list for the specific event they are waiting for with
> wait_for_event(). If they exit early, they will take themselves off
> with stop_waiting_for_event(). When the event occurs, the thread
> processing the event will call wakeup_event_waiter() to remove all
> clients from that wait list, and send a wakeup to the uslsnr thread
> telling it to check the event waiters. This works via an eventfd, using
> the same code as idle_fd currently does. Waiting clients check if their
> event has occured by checking if they are still on a wait list, via
> finished_waiting().
> 
> Signed-off-by: Benjamin Marzinski <bmarzins@redhat.com>
>
> [...]
> 
> @@ -397,6 +427,54 @@ static void wakeup_idle_listener(void)
>  	wakeup_listener(idle_fd);
>  }
>  
> +/*
> + * This function must only be called by the uxlsnr thread (usually by a
> + * cli_hander) since c->is_waiting can only be accessed by the uxlsnr thread

Typo: "cli_hander".


> [...]
> 
> @@ -549,8 +626,11 @@ static int client_state_machine(struct client *c, struct vectors *vecs,
>  			check_for_locked_work(c);
>  			pthread_cleanup_pop(1);
>  			condlog(4, "%s: cli[%d] grabbed lock", __func__, c->fd);
> -			set_client_state(c, CLT_SEND);
> -			/* Wait for POLLOUT */
> +			if (!c->error && c->is_waiting)

Do we need to call stop_waiting_for_event() if c->is_waiting and c->error?

Regards,
Martin

-- 
Martin Wilck <mwilck@suse.com>
