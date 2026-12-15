Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797349148;
	b=kLzVy2pCTXuV4TdbHNcB3gqq93m0TcRAZod1RPmRoDwbXoJjmkolcPsmmWDWF6fRbk26
	 mLt2d/qQJeTSjV4Xq+TC5RvxLCyNOyGGHoTXavIi2VK5SQr6SJ0ZQdxbVl4fKIjbFtREN
	 ng8qLdtBiWWXFo07euWJ+KCHAZqgRUxYuYXU+3aYooBLJUC1NotPHC9seaJXhi9fl50JI
	 RwScwqpvr+j3wStd7+U5ZO8lG25z2N4iUIvMxjX9eV8PPRAWgPYrm2chrWBzj9GuI1ekr
	 GmAYyhBuETObL3O8Yte6ruf8nP+/4hHyBaAUxDaTSEJg9ZLwA6AuuvKucCb404GKAkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797349148;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:To:Cc:In-Reply-To:References:Date:
	 Message-Id:X-Mailer;
	bh=H67KaR4pufdWNLVSxAiftmZiqX37VCYUDUg7axUuVfw=;
	b=kGeJ7qmshi6WdK7gpyqFU/9gm5MGlUR7v3SkKxLwgu26LIZBrq9Gb1MLwLXAMlPualUs
	 eyV6OktJ45C3iRgw6Lu92pQY4osdky24zlL2KXAggEN41U5MRl7IBIGxh9sT1rdmXqv7q
	 OARB+NtfwOV6FL4Wy+Uu28xIHFvmZhcGCVNELia6kfjIfmVnizrhkultOHxm54VmDbdgz
	 IUTR85DAJ2UykrFhQHOKi36kqL8s/jJpvTFnLTGobcXrb9Sb5ZqfxX/w1Zc2jTqnPuojc
	 OyYzpmWD7oyKl8nazdNDSnebIUaIC3IOuAdBbsyRgVrRZG128hYt+SOqcSA8fZqV65Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=EouOWohU;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6415606A33D
	for <dm-devel@lists.linux.dev>; Tue, 15 Dec 2026 15:39:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6415606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=EouOWohU
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bd8159a322so7999655e9.1
        for <dm-devel@lists.linux.dev>; Tue, 15 Dec 2026 07:39:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1797349146; x=1797953946; darn=lists.linux.dev;
        h=message-id:date:references:in-reply-to:cc:to:subject
         :content-transfer-encoding:content-type:mime-version:from:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=H67KaR4pufdWNLVSxAiftmZiqX37VCYUDUg7axUuVfw=;
        b=EouOWohUw0X4PAah+afwlZmPwd2IvLT+PTM6xGUbN2jae082CBrEe7hzHujTmTdb82
         2KA8y6m4TMSjjgUmxTBvphe9/1hsuTflYEinY41ggXGNOEjwAWj6I+frGfN8awyB8D2v
         3w9b+sItQlVd0TVJkFaO/WAGtkaQDdKWdseUXCmd0wu6MMYwMcfK+iAIWu/ruO5Cma8o
         FPAHK5t6V6j2Q89l5SI9tv3CodfIGFtqOnu7MV/QJQzMfLoxyz9Rzkh4H9clk8+8F5LK
         UlDGiexGEFcdmMgMArnCbla+pE9wgQUZFNyZ2Zo0bza7kSyD8C+hVpCKF69IRs0NwQIR
         rwug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797349146; x=1797953946;
        h=message-id:date:references:in-reply-to:cc:to:subject
         :content-transfer-encoding:content-type:mime-version:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=H67KaR4pufdWNLVSxAiftmZiqX37VCYUDUg7axUuVfw=;
        b=eJxamiqhxAaiH3tjM1VpDR3JOmgGksRpDPWINiL12xJixPpGu5Im9XDObgNinLSGrm
         Pm08UFHDTtbHfZ9DZYbeloebMEfLHgwCOkHk0cuI9BeQLPsdlIb2pumgRsjoKpMXT1NC
         YVeRYNx2GsH0b2B8m9PyAdsLlF3Ez7Y3Y2YQen+UBtA/gvEqtCiG8yQl1KnCLGQQzIm6
         YUs2y3RDMXkr4japCSkZyarKbNCTEzyi6tczvGXtM1y6tfshbM3kkxUcGtUmm833bZu+
         3NCxnuIikM/Ix2mRDSaUkHZhoyzNdVvT3oBHbVJXcVOSu5OIVSCCLIOE/7emPFjl9vwe
         /QIA==
X-Forwarded-Encrypted: i=1; AL+hErHY9SwEoT2tQoBiy2MJpNWDt1eJ/N3sLjOO0jdG280/o1aG3EBUbVAmXmgkHng4yu2J9B9G+gs15A==@lists.linux.dev
X-Gm-Message-State: AB4q+uGquVAX8gfZ9YxO6hYmsub+W4qLYuYKpvoIkNtkTd5y5Np583mw
	K0l8WTPbqFRhdniFrAxlWpBDVuW6sC3lvSodc/18IQu5M3yzN2G8BKdY2pCtjZoVtAPARsV7Rx1
	6Om/m/G0=
X-Gm-Gg: AZFdTZdjJJBrltGV6BP2mBHUfoky4vh1Nvdbh6YLNI7rDPBTBj2t60a2VjFyUtgsaLp
	AXndEqnMoGEU72GnN/KFGHm3+Xk+ZoyxOnJrnkh8jh6tPQ2onR75CkzZk/2DgBLxCTPaBareaZc
	QYA6iEhc7iK38unnEDbOWJLe6mtTdAg8ljVZJVWKTnjL4U5x0OdJY2M9ighxVX13Dlm/itykCvk
	tjv1OdNKQgvw1UYDoCed+r5/ZP0jFGU7m4GKRA1k/FOonZ8hhNlIWACSsCaXFTrHobdTMGAKw4E
	4yKUnWC4f4BX8UQMDqIM26TEyC/2Z4LG2dLi+/Vzb6JBZ8zdD4SwnedV4FOOOa29AvGnrP/JJUX
	IWPeR8Xoy90/ggqOVXlQBfVjlPUVxmh/8wcQ39UNzAbb6fyHdBhHBv12FVDQffvrysbJTBKDo32
	XtRx3q7wdm2C5RfHefAbc1tb2a/Pcx8/PuqZd/sfKRkB6QGLfXlXyV1Wi3at+k8WbtYgisH4eFf
	9nUiN+8CQIuViJWWAgJS0EZxL9LFd7FbTpg8OIhqJrmUrgi9cQUQqGc/9z38rFByE0O6QSioCTT
	cgDd2FQRqrOEASMtko/AIvZTx4p11MQryoEhot6l4Ufk6GvDctR1LQG668P/aYziJNCDgFW2l4n
	4CkUW04FzWkQOntx8eI7t3sx0SQ54BWazsppiig==
X-Received: by 2002:a05:600d:6504:20b0:4bd:88c7:f604 with SMTP id 5b1f17b1804b1-4bd88c7fb09mr63802215e9.24.1797349145908;
        Tue, 15 Dec 2026 07:39:05 -0800 (PST)
Received: from localhost (p200300de37172700e7f885d729fa4be7.dip0.t-ipconnect.de. [2003:de:3717:2700:e7f8:85d7:29fa:4be7])
        by smtp.gmail.com with UTF8SMTPSA id ffacd0b85a97d-4e967168002sm3963505f8f.14.2026.12.15.07.39.04
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 07:39:05 -0800 (PST)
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
Subject: Re: [PATCH v2 1/2] multipathd: add an interactive help command
To: Ganesh Andhale <gandhale@redhat.com>
Cc: christophe.varoqui@opensvc.com, dm-devel@lists.linux.dev, 
 bmarzins@redhat.com, mwilck@suse.com
In-Reply-To: <20261214171340.75333-1-gandhale@redhat.com>
References: <20261214171340.75333-1-gandhale@redhat.com>
Date: Tue, 15 Dec 2026 16:38:59 +0100
Message-Id: <179734913972.76906.890226212735406366.b4-review@b4>
X-Mailer: b4 0.17-dev

> Add help and its ? alias so users can list supported commands directly.
> Reuse the generated command reference to keep the output in sync with the
> registered commands. Allow non-root users to run help without taking the
> map state lock.
> 
> Document the command and cover both spellings in the parser tests.
> 
> Suggested-by: Martin Wilck <mwilck@suse.com>
> Signed-off-by: Ganesh Andhale <gandhale@redhat.com>
> Reviewed-by: Benjamin Marzinski <bmarzins@redhat.com>


This patch doesn't apply cleanly either, apparently because you based
it on your "reload flush" set. You can do this if the previous series
is reviewed and applied, but not otherwise. You'd at least need to
tell us how to apply the patch.

In general, you could have sent both the "reload flush" set and this
one in a single "misc enhancements" series. Since there are open review
comments on both series, you could actually join them into a single v3
series.


> ---
>  multipathd/callbacks.c     |  1 +
>  multipathd/cli.c           | 10 +++++++---
>  multipathd/cli.h           |  3 ++-
>  multipathd/cli_handlers.c  |  9 +++++++++
>  multipathd/multipathd.8.in |  5 +++++
>  multipathd/uxlsnr.c        |  3 ++-
>  tests/cli.c                |  4 ++++
>  7 files changed, 30 insertions(+), 5 deletions(-)
>
> diff --git a/multipathd/callbacks.c b/multipathd/callbacks.c
> index 8637506..6ff1b76 100644
> --- a/multipathd/callbacks.c
> +++ b/multipathd/callbacks.c
> @@ -1,5 +1,6 @@
>  void init_handler_callbacks(void)
>  {
> +	set_unlocked_handler_callback(VRB_HELP, HANDLER(cli_help));
>  	set_handler_callback(VRB_LIST | Q1_PATHS, HANDLER(cli_list_paths));
>  	set_handler_callback(VRB_LIST | Q1_PATHS | Q2_FMT, HANDLER(cli_list_paths_fmt));
>  	set_handler_callback(VRB_LIST | Q1_PATHS | Q2_RAW | Q3_FMT,
> diff --git a/multipathd/cli.c b/multipathd/cli.c
> index 6e8a3b6..445231a 100644
> --- a/multipathd/cli.c
> +++ b/multipathd/cli.c
> @@ -176,6 +176,8 @@ load_keys (void)
>  
>  	r += add_key(keys, "list", VRB_LIST, 0);
>  	r += add_key(keys, "show", VRB_LIST, 0);
> +	r += add_key(keys, "help", VRB_HELP, 0);
> +	r += add_key(keys, "?", VRB_HELP, 0);

"help" is ok, but I'd rather not have "?" here. The effect for the user
is almost the same anyway.

>  	r += add_key(keys, "add", VRB_ADD, 0);
>  	r += add_key(keys, "remove", VRB_DEL, 0);
>  	r += add_key(keys, "del", VRB_DEL, 0);
> @@ -445,11 +447,13 @@ do_genhelp(struct strbuf *reply, const char *cmd, int error) {
>  	return get_strbuf_len(reply) - initial_len;
>  }
>  
> -
> -void genhelp_handler(const char *cmd, int error, struct strbuf *reply)
> +int genhelp_handler(const char *cmd, int error, struct strbuf *reply)
>  {
> -	if (do_genhelp(reply, cmd, error) == -1)
> +	if (do_genhelp(reply, cmd, error) == -1) {
>  		condlog(0, "genhelp_handler: out of memory");
> +		return 1;
> +	}
> +	return 0;
>  }
>  
>  char *
> diff --git a/multipathd/cli.h b/multipathd/cli.h
> index 8de7d5b..e903d63 100644
> --- a/multipathd/cli.h
> +++ b/multipathd/cli.h
> @@ -41,6 +41,7 @@ enum {
>  	VRB_GETPRHOLD		= 26,
>  	VRB_SETPRHOLD		= 27,
>  	VRB_UNSETPRHOLD		= 28,
> +	VRB_HELP		= 29,
>  
>  	/* Qualifiers, values must be different from verbs */
>  	KEY_PATH		= 65,
> @@ -150,7 +151,7 @@ int set_handler_callback__ (uint32_t fp, cli_handler *fn, bool locked);
>  
>  int get_cmdvec (char *cmd, vector *v, bool allow_incomplete);
>  struct handler *find_handler_for_cmdvec(const struct vector_s *v);
> -void genhelp_handler (const char *cmd, int error, struct strbuf *reply);
> +int genhelp_handler (const char *cmd, int error, struct strbuf *reply);
>  
>  int load_keys (void);
>  char * get_keyparam (vector v, uint8_t code);
> diff --git a/multipathd/cli_handlers.c b/multipathd/cli_handlers.c
> index fc62396..fa08332 100644
> --- a/multipathd/cli_handlers.c
> +++ b/multipathd/cli_handlers.c
> @@ -33,6 +33,15 @@
>  #include "cli_handlers.h"
>  #include <ctype.h>
>  
> +static int cli_help(void *v, struct strbuf *reply, void *data)
> +{
> +	if (genhelp_handler("help", 0, reply)) {
> +		truncate_strbuf(reply, 0);
> +		return 1;
> +	}
> +	return 0;
> +}

Nit: please add a condlog(3) message here, like for the other list/show commands.

> +
>  static struct path *
>  find_path_by_str(const struct vector_s *pathvec, const char *str,
>  		  const char *action_str)
> diff --git a/multipathd/multipathd.8.in b/multipathd/multipathd.8.in
> index 7034646..26fcebd 100644
> --- a/multipathd/multipathd.8.in
> +++ b/multipathd/multipathd.8.in
> @@ -137,6 +137,11 @@ was set for the daemon using \fImultipathd.socket\fR or the
>  The following commands can be used in interactive mode:
>  .
>  .TP
> +.B help|?
> +Show the list of supported interactive commands. This command is available to
> +non-root users.

Remove the '?'.

Further down, the man page still states "multipathd will accept \fBlist|show\fR
commands from any user". Please fix that, too.

Regards
Martin

-- 
Martin Wilck <mwilck@suse.com>
