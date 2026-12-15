Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797349149;
	b=4wDr2KcCh1K0JIs5ncaq+Pr7DwBdBgs+xGM1hiftgfFHZj09cISPCgHcaxqrCigWSLGK
	 M33xZzJGpKDopu+IeL+YXf6XJEhDkWAzc4vaKUZ/u6e39hMAc/D5o1eDsze/jSzlXNzP+
	 gbSLmtuL3EV/04/zIxrPYllraQlChj/fY/db4EiGWR2bQVL2b7UXhW9jJHWC69WUXzkSJ
	 SRdmmG305B0VdTJKXVuzupXApCccpGXQyUIrgIUeVu0E2h5poXYBmGTeg57A40qD0Y2D8
	 97jCmVXcz5bRwa+i1hhMUI689D5br8DyfxGgEBbmYNv5xSNgqGoxGeaICd0fM2min1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797349149;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:To:Cc:In-Reply-To:References:Date:
	 Message-Id:X-Mailer;
	bh=j+5NaQTkRW7/Py4w+9xKivkwgSrFbt/R+tvpjbXEjtY=;
	b=kaexEtN3CsooPKvXbiJ300KnBbHMvChRMam9kF94OKsFF86yJ0LG6RJPz3rbBu+B4/C7
	 Lf76ffZs1UtYohQoMS7ym6lU7PVo4IZZwN+gQkKkKf/u9FkZFwq55oQwKDiOc2y3ltXYU
	 ksVDqBCGHLGjuvA6xBZRr4vh63gYH8V48yAA1ZJ0MLH5ZTRoLiKo4tgKOQhcMs8OP5wVW
	 Vm0FWOe2K66WxnOMP9vYZ3NvXjbHcRcGq580SSFd1/AxiM/EeUdTGTLw7RP43EAOYFZoh
	 vZK+NYNvuleLK6n1kq3nwQxExWABThukYPTLnf0DfV6gXO9xMN+UxEBYEwzJT6tgcWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=P3+rOsPE;
	arc=none smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E108D606A33A
	for <dm-devel@lists.linux.dev>; Tue, 15 Dec 2026 15:39:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E108D606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=P3+rOsPE
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c5198302d38so156905866b.0
        for <dm-devel@lists.linux.dev>; Tue, 15 Dec 2026 07:39:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1797349147; x=1797953947; darn=lists.linux.dev;
        h=message-id:date:references:in-reply-to:cc:to:subject
         :content-transfer-encoding:content-type:mime-version:from:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=j+5NaQTkRW7/Py4w+9xKivkwgSrFbt/R+tvpjbXEjtY=;
        b=P3+rOsPEBEdM9S02CMf2YCi8Yg2g/f80kjcvmlXCBeqJMkUdRbN5JVGSygkanjVplz
         AU97xwJPau2CaZG2pLn6NOyQWe5PyO76mAL92y8zM0nV/DlkLRR/DOszkweS5dCAMbIq
         NMFaKH4DrsJXfb5m/om9ZcevE/8PZdJeOFURYvpflUCwHv5yupSyke7Z3Bk0U/xnUZI8
         gA+X87IIzhkeLVBCvECW04vPq5zFcj/265tsKGTnMhNFf4SRHJvujC3Mc5fNL6R1suWB
         Ci0V+7anEvt2NU8g/3liIBCUfZAw70XtbWi00wxz4w3siGI10SIjYg/WTKM0h4Q3/nl7
         Ep/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797349147; x=1797953947;
        h=message-id:date:references:in-reply-to:cc:to:subject
         :content-transfer-encoding:content-type:mime-version:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=j+5NaQTkRW7/Py4w+9xKivkwgSrFbt/R+tvpjbXEjtY=;
        b=RS0yK/dyAoY5/qzT8+5PKnD6b+j12A6VHp5iNM46bwV9AkcBQSZJzHAG6rPfyAq3hr
         D6ax8Clwsav859rXuRv5pkMPFqoh26TyvVWwTYwrA9mV5ChWt3p9tV6mMI5zzrnIIpEp
         YBmuBBdiHBtUmHbIgs1Zs7LXfGblGwLG4kH9G8mE/yzL9FZRRbmvJ1+oWYyrlpreCwNP
         WSkRp02IdXOp0VnXcxvz/EsJBa2qIgEA13NY28+feeQ1FBqClMPI5mX8kE8Z1Alz5c5E
         23zYO2eGRKhuoCdYjgfsZHxsHZGjoK52GQkuRjR/ooXSCeHlos7E59pUetI0Ds5P0eRe
         wgoA==
X-Forwarded-Encrypted: i=1; AL+hErEr6HqIUdirH1CD2QL3bkLSVdIC+vp5aPYzByl1ZKAL+BKF+IulxqWEb/XLagFWyXmK/bt3X7f/kA==@lists.linux.dev
X-Gm-Message-State: APuU4Z/qSSEsAL7ccgo5Tluj6Lw6gr0xIQA4vx6CkhJoLxQabJEK9LXS
	72a9n6cOtRqYX67v/g3zPI0bSJHhMTeFkDxICMJKTlISbMn8Z9E3pln4LimpDycAp2M=
X-Gm-Gg: AZFdTZdho0GsS7wW4B3wS1W2bPtqNAAKpm1zCrN+cUc1V3BhPXSIIu5QDbMJlGhpf5B
	E7HzbpQBd63Megcg2hTqbPdd4S9uLIR9LDniyJ8yMFsa7LovGTgLNfvoCOviUjJ1av7Oh3XmMBW
	Yd5YUcbra6FewBNfV4v6c6h0YBXmEVd2TqYIGfyJjBjrVDgoZKBywwMFbZA63cdFAX5JEen72Vx
	mxiANm+SEnPmGz5ah9fayceJpvhwroppwxN/xj/yucUXhC+MZ4o2bfXvUMoSGcZTxKEJBuJvnWh
	K82nOzGOCcGNDJmgrTNp33J0tY4qMVBiNyotlrNxytvG4Yr9tTd+TUlEnDe5tf7vx2NHFa9qUW4
	nZFipRjUPgYdPVI9Aq1BRse0M6wQD78OF/ijdAmMyiiokHpCqO71sMWCWFG9xFAB/YlDZUvz9it
	jF6m0HBOdIucIpfpRwIEpZnGcHPts3uYwqMz+coSVOrShugVOxGkWXoaa2MGrhTR3xN4c2tt6/f
	dDbwml6XKDwBGjS402wFKpUJ7tpYYhdVDSZgJPIEdZX3+hiex+5xCEpNyN9xSheN03qBQhU5C58
	Trm0gjlUdnJfsU1G8IowOGAqLkWvC8C+NHQK/yMUcSAxfl14+RBcgq3ZGr11qooHBSc10XXelXm
	qRbXMEx8/i+kTR11dhl04+lsZqeGCnI0N6/PVuA==
X-Received: by 2002:a17:907:3e1a:b0:c34:e9fe:82ed with SMTP id a640c23a62f3a-c564b369ab0mr214302766b.28.1797349146987;
        Tue, 15 Dec 2026 07:39:06 -0800 (PST)
Received: from localhost (p200300de37172700e7f885d729fa4be7.dip0.t-ipconnect.de. [2003:de:3717:2700:e7f8:85d7:29fa:4be7])
        by smtp.gmail.com with UTF8SMTPSA id ffacd0b85a97d-4e95e8f5a29sm4494746f8f.31.2026.12.15.07.39.06
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 07:39:06 -0800 (PST)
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
Subject: Re: [PATCH v2 2/2] multipathd: add an interactive show version
 command
To: Ganesh Andhale <gandhale@redhat.com>
Cc: christophe.varoqui@opensvc.com, dm-devel@lists.linux.dev, 
 bmarzins@redhat.com, mwilck@suse.com
In-Reply-To: <20261214171340.75333-2-gandhale@redhat.com>
References: <20261214171340.75333-1-gandhale@redhat.com>
 <20261214171340.75333-2-gandhale@redhat.com>
Date: Tue, 15 Dec 2026 16:38:59 +0100
Message-Id: <179734913973.76906.7029083252319404123.b4-review@b4>
X-Mailer: b4 0.17-dev

> Collect the multipath-tools, libdevmapper, kernel device-mapper, and
> dm-multipath target versions in one reply for troubleshooting. Reuse
> libmp_get_version() and print unknown for any unavailable component.
> 
> Register the command without the map state lock. Both show version and
> list version are available to non-root users. Document the command and
> test both spellings and their supported abbreviations.
> 
> Suggested-by: Martin Wilck <mwilck@suse.com>
> Signed-off-by: Ganesh Andhale <gandhale@redhat.com>
> ---
>  multipathd/callbacks.c     |  2 ++
>  multipathd/cli.c           |  1 +
>  multipathd/cli.h           |  2 ++
>  multipathd/cli_handlers.c  | 36 ++++++++++++++++++++++++++++++++++++
>  multipathd/multipathd.8.in |  7 +++++++
>  tests/cli.c                |  8 ++++++++
>  6 files changed, 56 insertions(+)
>
> diff --git a/multipathd/callbacks.c b/multipathd/callbacks.c
> index 6ff1b76..d0c2a76 100644
> --- a/multipathd/callbacks.c
> +++ b/multipathd/callbacks.c
> @@ -9,6 +9,8 @@ void init_handler_callbacks(void)
>  	set_handler_callback(VRB_LIST | Q1_MAPS, HANDLER(cli_list_maps));
>  	set_handler_callback(VRB_LIST | Q1_STATUS, HANDLER(cli_list_status));
>  	set_unlocked_handler_callback(VRB_LIST | Q1_DAEMON, HANDLER(cli_list_daemon));
> +	set_unlocked_handler_callback(VRB_LIST | Q1_VERSION,
> +				      HANDLER(cli_list_version));
>  	set_handler_callback(VRB_LIST | Q1_MAPS | Q2_STATUS,
>  			     HANDLER(cli_list_maps_status));
>  	set_handler_callback(VRB_LIST | Q1_MAPS | Q2_STATS,
> diff --git a/multipathd/cli.c b/multipathd/cli.c
> index 445231a..03a0722 100644
> --- a/multipathd/cli.c
> +++ b/multipathd/cli.c
> @@ -203,6 +203,7 @@ load_keys (void)
>  	r += add_key(keys, "group", KEY_GROUP, 1);
>  	r += add_key(keys, "reconfigure", VRB_RECONFIGURE, 0);
>  	r += add_key(keys, "daemon", KEY_DAEMON, 0);
> +	r += add_key(keys, "version", KEY_VERSION, 0);
>  	r += add_key(keys, "status", KEY_STATUS, 0);
>  	r += add_key(keys, "stats", KEY_STATS, 0);
>  	r += add_key(keys, "topology", KEY_TOPOLOGY, 0);
> diff --git a/multipathd/cli.h b/multipathd/cli.h
> index e903d63..60ee74e 100644
> --- a/multipathd/cli.h
> +++ b/multipathd/cli.h
> @@ -65,6 +65,7 @@ enum {
>  	KEY_KEY			= 83,
>  	KEY_PATHLIST		= 84,
>  	KEY_FLUSH_IO		= 85,
> +	KEY_VERSION		= 86,
>  };
>  
>  /*
> @@ -86,6 +87,7 @@ enum {
>  	Q1_ALL			= KEY_ALL << 8,
>  	Q1_DAEMON		= KEY_DAEMON << 8,
>  	Q1_STATUS		= KEY_STATUS << 8,
> +	Q1_VERSION		= KEY_VERSION << 8,
>  
>  	/* byte 2: qualifier 2 */
>  	Q2_FMT			= KEY_FMT << 16,
> diff --git a/multipathd/cli_handlers.c b/multipathd/cli_handlers.c
> index fa08332..4b61e6b 100644
> --- a/multipathd/cli_handlers.c
> +++ b/multipathd/cli_handlers.c
> @@ -42,6 +42,42 @@ static int cli_help(void *v, struct strbuf *reply, void *data)
>  	return 0;
>  }
>  
> +static int cli_list_version(void *v, struct strbuf *reply, void *data)

Nit: add condlog(3, "list version (operator)"); like the other list
handlers (e.g. cli_list_daemon()).

> +{
> +	static const struct {
> +		int source;
> +		const char *name;
> +	} components[] = {
> +		{ MULTIPATH_VERSION, "multipath-tools" },
> +		{ DM_LIBRARY_VERSION, "libdevmapper" },
> +		{ DM_KERNEL_VERSION, "kernel device-mapper" },
> +		{ DM_MPATH_TARGET_VERSION, "kernel dm-multipath target" },
> +	};
> +	unsigned int version[3];
> +
> +	for (size_t i = 0; i < ARRAY_SIZE(components); i++) {
> +		int ret;
> +
> +		if (libmp_get_version(components[i].source, version))
> +			ret = print_strbuf(reply, "%s: unknown\n",
> +					   components[i].name);
> +		else if (components[i].source == DM_LIBRARY_VERSION)
> +			ret = print_strbuf(reply, "%s: %u.%.2u.%.2u\n",
> +					   components[i].name, version[0],
> +					   version[1], version[2]);
> +		else
> +			ret = print_strbuf(reply, "%s: %u.%u.%u\n",
> +					   components[i].name, version[0],
> +					   version[1], version[2]);
> +		if (ret < 0) {
> +			truncate_strbuf(reply, 0);
> +			return 1;
> +		}
> +	}
> +
> +	return 0;
> +}
> +
>  static struct path *
>  find_path_by_str(const struct vector_s *pathvec, const char *str,
>  		  const char *action_str)
> diff --git a/multipathd/multipathd.8.in b/multipathd/multipathd.8.in
> index 26fcebd..0bf1b7e 100644
> --- a/multipathd/multipathd.8.in
> +++ b/multipathd/multipathd.8.in
> @@ -236,6 +236,13 @@ paths, and whether multipathd is currently handling a uevent.
>  Show the current state of the multipathd daemon.
>  .
>  .TP
> +.B list|show version
> +Show the versions of multipath-tools, libdevmapper, kernel device-mapper, and
> +the kernel dm-multipath target. Unavailable versions are shown as
> +.BR unknown .
> +This command is available to non-root users.

Remove this sentence. It's stated elswhere that list|show commands are available
to any user.

-- 
Martin Wilck <mwilck@suse.com>
